From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Sat, 22 May 2021 00:06:15 +0000
Message-ID: <85073.c846315850@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-846315850
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally have some time to poke at this. It appears that `/sys/fs/pstore` will automatically be mounted if `pstore` is built into the kernel (`CONFIG_PSTORE=y`) or it's loaded prior to `/sys` being mounted the first time (in stage 1, `boot.kernelModules` are loaded after the special filesystems are mounted).

The machine I initially encountered the on-boot failure is an aarch64 host running a custom kernel with `CONFIG_PSTORE=y`. With mount-pstore disabled:
```
[root@serotina:~]# uname -a
Linux serotina 5.12.5 #1-NixOS SMP Tue Jan 1 00:00:00 UTC 1980 aarch64 GNU/Linux

[root@serotina:~]# systemctl status mount-pstore
● mount-pstore.service
     Loaded: masked (Reason: Unit mount-pstore.service is masked.)
     Active: inactive (dead)

[root@serotina:~]# mount | grep pstore
pstore on /sys/fs/pstore type pstore (rw,nosuid,nodev,noexec,relatime)

[root@serotina:~]# zcat /proc/config.gz | grep CONFIG_PSTORE=
CONFIG_PSTORE=y
```
On the regular kernel, pstore is built as a module:
```
[root@malus:~]# uname -a
Linux malus 5.10.37 #1-NixOS SMP Fri May 14 07:50:46 UTC 2021 x86_64 GNU/Linux

[root@malus:~]# systemctl status mount-pstore
● mount-pstore.service
     Loaded: masked (Reason: Unit mount-pstore.service is masked.)
     Active: inactive (dead)

[root@malus:~]# mount | grep pstore

[root@malus:~]# zcat /proc/config.gz | grep CONFIG_PSTORE=
CONFIG_PSTORE=m

[root@malus:~]# lsmod | grep pstore
efi_pstore             16384  0
pstore                 28672  1 efi_pstore
```
On a machine with `CONFIG_PSTORE=y`, I used an audit rule to trace all mount syscalls:

Audit configurations
<pre>
{
  boot.kernelParams = [ "audit=1" "audit_backlog_limit=500" ];
  security.audit = {
    enable = true;
    rules = [
      "-a exit,always -S mount"
    ];
  };
  security.auditd.enable = true;
  &#35; Add rule before systemd starts
  boot.initrd.postDeviceCommands = ''
    ${pkgs.audit}/bin/auditctl -a exit,always -S mount
  '';
}
</pre>

Looking at the audit logs I couldn't find a call that specifically mounted `/sys/fs/pstore` so I don't think it's coming from userspace. If I modify stage 1 and `nixos/modules/tasks/filesystems.nix` to mount `/sys` after `boot.kernelModules` are loaded, `/sys/fs/pstore` is automatically mounted.

However, this doesn't explain why the initial activation will cause the failure. Remounting `/sys` after pstore is loaded doesn't appear to automatically mount `/sys/fs/pstore`, so we're missing something here.

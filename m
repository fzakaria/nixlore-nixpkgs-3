From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Mon, 26 Mar 2018 20:33:34 +0000
Message-ID: <36978.c376302304@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-376302304
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 some quick first tests show you need ` boot.kernelParams = [ "security=selinux" "selinux=1" ];` to boot nixos with selinux. Then the logs look promising: 
 
```
# dmesg | grep -i selinux
[    0.001588] SELinux:  Initializing.
[    0.001592] SELinux:  Starting in permissive mode
[    0.382732] SELinux:  Registering netfilter hooks
[    1.574033] systemd[1]: systemd 237 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN -PCRE2 default-hierarchy=hybrid)
```
However, after boot selinux still shows as disabled: 
```
# sestatus
SELinux status:                 disabled
```
I suspect the `-SELINUX` in systemd build config prevents it from working, so we would probably have to override and rebuild systemd. Don't know how to do that (it's a separate NixOS repo ?). 
Anyway, this situation looks already better than selinux 2.4 which caused systemd-related kernel backtraces...

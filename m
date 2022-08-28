From: "Adrien-Luxey" <Adrien-Luxey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Sun, 28 Aug 2022 23:02:19 +0000
Message-ID: <73404.c1229572356@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1229572356
X-GitHub-Login: Adrien-Luxey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using 22.05, following the [install guide for Kimsufi](https://nixos.wiki/wiki/Install_NixOS_on_Kimsufi#Installing_NixOS) and the [remote unlocking guide](https://nixos.wiki/wiki/Remote_LUKS_Unlocking) from the wiki. 

* This directive: `boot.initrd.hostKeys = [ "/etc/secrets/initrd/ssh_host_rsa_key" "/etc/secrets/initrd/ssh_host_ed25519_key" ];`
* The keys are in `/mnt/etc/secrets/initrd/` according to the host. 

I get the following error message: 

```
mktemp: failed to create directory via template ‘/tmp/initrd-secrets.XXXXXXXXXX’: No such file or directory
failed to create initrd secrets: No such file or directory
```

Both proposed hacks did not work:

* A variation of `nixos-enter` then `nixos-install --root /` fails with `error: file 'nixpkgs/nixos' was not found in the Nix search path (add it using  or -I)`

    `nixos-enter` previously said `chroot: failed to run command ‘systemd-tmpfiles’: No such file or directory`

    Maybe I simply don't know how to chroot, maybe it's `nixos-enter`'s fault?
    
* `mkdir /mnt/mnt && mount --bind /mnt /mnt/` followed by an install (without `nixos-enter`) yields the same error message: `‘/tmp/initrd-secrets.XXXXXXXXXX’: No such file or directory`
    
    Not surprising, given that the path did not contain `/mnt...` as previously reported.

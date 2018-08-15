From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add option to run qemu as non-root
Date: Wed, 15 Aug 2018 08:43:04 +0000
Message-ID: <37281.c413133203@nixpkgs.nixlore.dev>
In-Reply-To: <37281@nixpkgs.nixlore.dev>
References: <37281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37281#issuecomment-413133203
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interactiosn between 9p/libvirt/qemu can be a real pain (dynamic_ownership being a false hope). After hours of fiddling the only configuration that worked for me to have the /nix/store owned by root while retaining the capaibily to share home folders with my VM was to mount these folders as mapped and run qemu as myself.

```
    qemuVerbatimConfig = ''
      namespaces = []
      user="teto"
      group="users"
      
      # Whether libvirt should dynamically change file ownership
      # to match the configured user/group above. Defaults to 1.
      # Set to 0 to disable file ownership changes.
      dynamic_ownership = 0
    '';
```
This PR prepends another user such that I have:
```
      user="qemu-libvirtd
      group="qemu-libvirtd"
      user="teto"
      group="users"
```
and apparently libvirtd only picks the first user since reverting the PR let my VM start contrary to the behavior with this PR:
```
[nix-shell:~/nixops]$ nxp start
main> starting...
libvirt: QEMU Driver error : internal error: process exited while connecting to monitor: 2018-08-15T08:19:45.216208Z qemu-system-x86_64: -drive file=/var/lib/libvirt/images/nixops-11975c3a-9f99-11e8-b944-309c233b770e-main.img,format=qcow2,if=none,id=drive-ide0-0-0: Could not open '/var/lib/libvirt/images/nixops-11975c3a-9f99-11e8-b944-309c233b770e-main.img': Permission denied
error: internal error: process exited while connecting to monitor: 2018-08-15T08:19:45.216208Z qemu-system-x86_64: -drive file=/var/lib/libvirt/images/nixops-11975c3a-9f99-11e8-b944-309c233b770e-main.img,format=qcow2,if=none,id=drive-ide0-0-0: Could not open '/var/lib/libvirt/images/nixops-11975c3a-9f99-11e8-b944-309c233b770e-main.img': Permission denied
```

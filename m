From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fileSystemOpts.autoResize not working on ec2
Date: Tue, 27 Jun 2017 20:05:21 +0000
Message-ID: <26910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26910
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Rebooting a NixOS instance on ec2 does not resize the root volume even though `autoResize = true;`


### Steps to reproduce
- Created one of the amazon ec2 instances: nixos-17.03.885.6024dd4067-x86_64-hvm-ebs
- Resize the ebs volume associated with the instance using the aws console.
- Reboot the instance.
- View `df -h` to see that nothing has changed
- view `dmesg | less`
Find this in the error logs:

```
[    0.903378] stage-1-init: resizing /dev/disk/by-label/nixos...
[    0.906550] stage-1-init: resize2fs 1.43.4 (31-Jan-2017)
[    0.908354] stage-1-init: Please run 'e2fsck -f /dev/disk/by-label/nixos' first.
[    0.908990] stage-1-init: mounting /dev/disk/by-label/nixos on /...
```




## Technical details

* System: 17.09.git.8dda321 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.03.885.6024dd4067"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26910

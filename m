From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox 'cannot coerce an integer to a string'
Date: Mon, 06 Feb 2017 05:33:36 +0000
Message-ID: <22487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22487
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I tried to upgrade today, I get this error:

```
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/16.09-small/nixos-16.09.1644.d837e52/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/16.09-small/nixos-16.09.1644.d837e52/nixexprs.tar.xz’... [0/0 KiB, 0.0 KiB/s]
unpacking channels...
building Nix...
building the system configuration...
error: cannot coerce an integer to a string, at /nix/store/mz4vq8b7vrlbwmmlqhdglq475irv7wb7-nixos-16.09.1644.d837e52/nixos/pkgs/applications/virtualization/virtualbox/default.nix:27:13
(use ‘--show-trace’ to show detailed location information)
```

The line corresponding to error is this:

```
    name = "Oracle_VM_VirtualBox_Extension_Pack-${version}-${extpackRev}.vbox-extpack";
```

### Steps to reproduce
Using 16.09-small, installed virtualbox and extension pack. Try to upgrade.


## Technical details

* System: 16.09.1622.e67d70f (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.1644.d837e52

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22487

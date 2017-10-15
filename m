From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poor errors on misconfigured cross-compilation
Date: Sun, 15 Oct 2017 12:38:48 +0000
Message-ID: <30431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30431
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've spent a fair amount of time trying to bring up cross-compilation environment with Nix. One issue that has come up again and again (and that I am struggling with currently) is errors along the lines of,

```
$ nix-env -f default.nix -i -A blockEng.linux --show-trace
installing ‘linux-4.9-arm-unknown-linux-gnueabihf’
error: while evaluating the attribute ‘configurePhase’ of the derivation ‘linux-4.9-arm-unknown-linux-gnueabihf’ at /home/ben/block-eng/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘patches’ of the derivation ‘linux-config-4.9-arm-unknown-linux-gnueabihf’ at /home/ben/block-eng/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
attribute ‘crossDrv’ missing, at /home/ben/block-eng/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:92:18
```

Would it be possible to provide a more descriptive error message in this case?

### Steps to reproduce

Unfortunately I'm not yet sure what I'm doing wrong, so it's tough saying.

## Technical details

* System: Debian 9
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: 4a01ad0e9992d3b2a369ce21f9d9dee980f83581
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30431

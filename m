From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloud-utils: depends on sed being available as gnused
Date: Thu, 26 May 2016 23:02:41 +0000
Message-ID: <15736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15736
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[cloud-utils](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/cloud-utils/default.nix) depends on the `gnused` binary being in `$PATH`, but stdenv has sed as just `sed`.
### Steps to reproduce

```
$ nix-shell -p cloud-utils
$ growpart /dev/sda 1
# I assume this fails, reported by jeaye on IRC
```

Or just:

```
$ nix-shell -p cloud-utils --run 'gnused --version'
/run/user/1000/nix-shell.x2PKAC/rc: line 1: gnused: command not found
```
## Technical details
- System: (NixOS: 16.03)
- Nix version: 1.11.2
- Nixpkgs version: unstable and master
## Cause and proposed solution

In `buildPhase`, use of `sed` is replaced by `gnused` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/cloud-utils/default.nix#L14). I traced that code back to [this commit](https://github.com/NixOS/nixpkgs/commit/044a24e58bcf4cf48df02df936c542839fb08d90) which also includes [this line](https://github.com/NixOS/nixpkgs/commit/044a24e58bcf4cf48df02df936c542839fb08d90#diff-657f0a66367fa9a3b575d28f508a3e62R26) making sed available as `gnused`, but these are now separated in the codebase.

In [amazon-grow-partition](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-grow-partition.nix), cloud-utils is used in the original context (in initrd) where `gnused` is still explicitely made available, but of course this doesn't hold when using cloud-utils elsewhere.

It was mentioned on IRC by clever that using absolute paths instead of relying on PATH here would perhaps mess with the closure size of the initrd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15736

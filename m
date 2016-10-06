From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron fails to build on OSX because assertion fails in libcap/default.nix
Date: Thu, 06 Oct 2016 18:17:46 +0000
Message-ID: <19308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19308
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `electron-1.2.2` package fails to build on OS X because an assertion fails:

```
installing ‘electron-1.2.2’
error: assertion failed at /nix/store/2k70j2jyvj7z27l4gwf5mx1l8n8zg3ai-nixpkgs-17.03pre93030.548bcd0/nixpkgs/pkgs/os-specific/linux/libcap/default.nix:2:1
```

Since `libcap` is in `os-specific/linux`, I'm guessing the `electron` package should check whether it's on Linux before requiring it as a dependency. 

The failed assertion:

```
{ stdenv, fetchurl, attr, perl, pam ? null }:
assert pam != null -> stdenv.isLinux;
```
### Steps to reproduce

On OS X:

```
nix-env -i electron
```
## Technical details
- System: OS X 10.11.6
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 17.03pre93030.548bcd0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19308

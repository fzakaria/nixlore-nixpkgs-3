From: "cwiggs" <cwiggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin should support darwin
Date: Tue, 22 Oct 2019 16:05:52 +0000
Message-ID: <71689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71689
X-GitHub-Login: cwiggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
firefox-devedition-bin seems to not allow installation on MacOS, but there a commits that 
make me think darwin support was added?

Here is the commit that seems to add darwin support: [commit](https://github.com/NixOS/nixpkgs/commit/8fba05403ae6c34790179dc10fe048e67a40e243#diff-d546c0cc4fa5e6ccb4772cdeab3c38a8)

### Steps to reproduce
```
$ sw_vers
ProductName:    Mac OS X
ProductVersion: 10.14.6
BuildVersion:   18G103

$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable

$ nix-env -i firefox-devedition-bin
installing 'firefox-devedition-bin-70.0b2'
error: Package ‘firefox-devedition-bin-70.0b2’ in /nix/store/b01n50s0yx4yrnjnk954p9h4dg44098a-nixpkgs-20.03pre197053.d08a7431561/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix:180 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
## Technical details
```
$ nix run nixpkgs.nix-info -c nix-info -m
[2 copied (0.0 MiB), 0.0 MiB DL]
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(chris_wiggins): `"nixpkgs-20.03pre197053.d08a7431561"`
 - nixpkgs: `/Users/chris_wiggins/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71689

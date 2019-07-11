From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ofBorg broken when evaulating xml
Date: Thu, 11 Jul 2019 11:29:37 +0000
Message-ID: <64622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64622
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When ofBorg tries to evaluate a package, he now gets tripped up by:
```
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
```
I bisected the offending commit to https://github.com/NixOS/nixpkgs/commit/f72d7c49d58e0ab1ea948e015eeee9b4b5af4036
```
$ nix-env -f ./ -qaP --xml --out-path --show-trace > /dev/null
[04:22:38] jon@jon-desktop /home/jon/projects/nixpkgs ((0426ae63f8a...)|BISECTING)
$ git bisect good
Bisecting: 0 revisions left to test after this (roughly 0 steps)
[f72d7c49d58e0ab1ea948e015eeee9b4b5af4036] Add optional Jupyter kernelspec options from the spec (#55989)
[04:22:42] jon@jon-desktop /home/jon/projects/nixpkgs ((f72d7c49d58...)|BISECTING)
$ nix-env -f ./ -qaP --xml --out-path --show-trace > /dev/null
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
```
### Steps to reproduce
```
git checkout f72d7c49d58e0ab1ea948e015eeee9b4b5af4036
$ nix-env -f ./ -qaP --xml --out-path --show-trace > /dev/null
trace: { argv = <CODE>; displayName = <CODE>; language = <CODE>; logo32 = <CODE>; logo64 = <CODE>; }
....
```
cc @FRidh

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64622

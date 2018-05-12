From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils: Since Version 2.30 strip is broken
Date: Sat, 12 May 2018 09:44:56 +0000
Message-ID: <40397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40397
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is a continuation of https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-387775835 ff.
Since Commit 3027bca dmd and the phobos static lib can be build but because the static lib contains missing sections dmd can't be used to compile a simple program.

Because dmd doesn't build on Master at the moment https://github.com/NixOS/nixpkgs/pull/40228 needs to be merged first as it fixes the compilation problems of dmd with glibc 2.27 on master. (nan.h error in port.c)

### Steps to reproduce

After building dmd from master with the changes from https://github.com/NixOS/nixpkgs/pull/40228 to fix the build create file test.d with the following contents:
```
import std.stdio;

void main()
{
	writeln("test");
}
```
Compile test.d with the dmd built from master with: `<pathToResult>/bin/dmd test.d`
The compilation crashes with linker errors.
Inspecting the standard lib phobos with `nm <pathToResult>/lib/libphobos2.a` shows that there are missing group infos in sections. See https://forum.dlang.org/post/uwdxarueshdizahjvvsu@forum.dlang.org for details.
Examining the lib with nm before commit 3027bca shows no such missing sections and the compilation of test.d works correctly.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132304.45cd6090d9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03"`
 - channels(thomad): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40397

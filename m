From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: principial linking problems when putting static and dynamic libraries into different directories
Date: Sat, 02 Jan 2016 09:14:13 +0000
Message-ID: <12085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12085
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently been digging into link errors introduced by splitting outputs, and there's a general problem for which I don't see any easy solution (yet). It again stems from assumptions that stuff is in the same directory, in particular static and dynamic version of the same library.

When linking, `ld` checks directories specified by `-L` in order and prefers dynamic libs by default, but it does so in each folder **separately**, therefore when dynamic and static versions are separate, the preference is "given" by directory order.

The order isn't very easy to affect. For example `gcc` also passes `${stdenv.cc.cc.out}/lib` by itself which currently contains some static libraries whose dynamic versions are split into a different output. Example: https://gist.github.com/vcunat/8e5d56eb4e5cf4a80944. I this case it wasn't possible to link against those libs, but I'm afraid there may be many hidden cases where static libraries were preferred unintentionally. Therefore I'd like to find a general solution instead of fixing up particular cases.

Any ideas? In the worst case we could patch `ld` to first search all dirs for dynamic version before trying static.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12085

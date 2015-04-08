From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP][DARWIN] libgsm: 1.0.13 -> 1.0.14 & improve cross platform support
Date: Wed, 08 Apr 2015 01:10:11 +0000
Message-ID: <7254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7254
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default Makefile for reference
https://gist.github.com/codyopel/747154cc34874dcb6e4d
dylib patch example (this is a patch for an already patched version)
https://searchcode.com/codesearch/view/37251938/

@spwhitt
Incase you can offer any help.
I originally had to had a few hacks to get this to build a shared library correctly for ELF platforms.  I started adding workarounds for Darwin but I have no clue if they work.  Basically the Makefile needs to be patched to build a dylib instead of building statically preferably.  I left the duplication of arguments between the ELF and Darwin hacks for now in case they need to be modified for Darwin.

If all else fails we can remove the darwin dylib hack and just build is staticly which it will do by default, then we only have to make sure it uses clang.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7254
base-commit: 2bc813dc5c19fde9a1842293994e2275cec7d6ff

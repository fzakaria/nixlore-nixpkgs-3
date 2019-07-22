From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: GDC
Date: Mon, 22 Jul 2019 13:48:12 +0000
Message-ID: <65267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65267
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

A GCC frontend for the D programming language.

GDC has some quirks in regards to its Dlang syntax validation an application I'd like to package relies on. Attempting to use another D compiler throws *alot* of errors and fixing the source to not rely on GDC-specific, old behaviour would require more than just afew changed lines. Hence, and with the [recently added GCC 9 being the first version to integrate GDC](https://github.com/NixOS/nixpkgs/pull/60860#issuecomment-490399485), I'd like to see it being added to nixpkgs :slightly_smiling_face: 

I gave it a shot some moons ago by adopting how `gfortran` is handled, but neglected it since then. I remember the compilation got stuck at `.libs/libgdruntime.so.76.0.3` aborting with alot of errors similar to
```
relocation R_X86_64_32 against '.rodata.str1.8' can not be used when making a shared object; recompile with -fPIC
```
I'm hoping someone else might be better at figuring out how to get it working.

**Metadata**

* homepage URL: https://gdcproject.org/ (possibly outdated since being integrated into upstream GCC)
* source URL: same as GCC
* license: GPL 3 or later (according to wiki)
* platforms: Linux, Darwin, Windows (according to wiki)

---

this new template selection thing seems pretty nice, :+1:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65267

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support libGL in non-NixOS Nixpkgs
Date: Tue, 28 May 2019 19:49:48 +0000
Message-ID: <62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62169
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to figure out some solutions for https://github.com/NixOS/nixpkgs/issues/9415, but wanted to see whether these ideas are workable. Feedback on this is appreciated!

The main goal here is to make libGL work out of the box on Nixpkgs without NixOS installed. This has been an issue for a long time, and could be fixed with adding `LD_LIBRARY_PATH`. I want this to work out of the box, though. I think there are two things we can do to improve this experience:

- Patch libglvnd to fallback to `__GLX_VENDOR_LIBRARY_NAME=mesa` when no system GL driver is found. This is software-based and slower, but at least it will work in a "pure" way. This could increase closure size, but I think those drivers might already be there.

- Add `/usr/lib/libGL.so` to the OpenGL RUNPATH. This is the location in almost every Linux distro, so it should be fairly predictable for us to use. This could be a libglvnd wrapped libGL though? This was already done for `/run/opengl-driver` in #60985. Ideally we could add `/usr/lib/libGL.so` without adding `/usr/lib/` to avoid adding tons of impurities.

Discussed in https://discourse.nixos.org/t/software-rendering-using-mesa-not-possible/3023/8

/cc @ambrop72 @vcunat @edahlgren @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62169

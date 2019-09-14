From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust Cross-Compiler doesn't build
Date: Sat, 14 Sep 2019 15:25:06 +0000
Message-ID: <68804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68804
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm out of things to try to get a working rustc+cargo that can cross-compile to mingw32 or mingwW64. Not even arm7l-hf works, which is more straightforward, in terms of building up the toolchain.

It should be as simple as using any of these to get a working cross-compiler:

        nix-build -A pkgsCross.armv7l-hf-multiplatform.cargo
        nix-build -A pkgsCross.mingw32.cargo
        nix-build -A pkgsCross.mingwW64.cargo

I believe this is probably broken in many places along the toolchain, from mingw32 trying to compile libc-dependent libs, to rustc's source code needing patches to get the target triplet interpreted correctly. The `rustc` package function was reworked some time ago to accept `pkgsBuild{Build,Host,Target}`, but I've had no success in using them and can't see how they ever worked to produce a cross-compiler.

@dvc94ch might know? I used some patches he submitted some years ago to get something working back on the old master branch.

I can add more detail about the specific failures, but I wanted to first check if anybody knew something I didn't about getting cross-compiling Rust working.

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.66, NixOS, 19.09.git.b1ef79196c2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: 893b50ab9d6bc345230a259a57fc1c7e959c2cc5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68804

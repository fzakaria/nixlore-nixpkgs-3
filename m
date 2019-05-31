From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass CARGO_HOME on more invocations of cargo
Date: Fri, 31 May 2019 20:49:40 +0000
Message-ID: <61194.c497855532@nixpkgs.nixlore.dev>
In-Reply-To: <61194@nixpkgs.nixlore.dev>
References: <61194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61194#issuecomment-497855532
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I lost the log, but I had an issue compiling cargo with it set to `$(pwd)` as it used two different directories at different times, using `$TMPDIR` worked.
It also needs to be set for the rustc compilation.
```
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -54,6 +54,8 @@ in stdenv.mkDerivation rec {
   # Increase codegen units to introduce parallelism within the compiler.
   RUSTFLAGS = "-Ccodegen-units=10";

+  # Cargo creates locks in `$CARGO_HOME/.cargo/.package-cache`, which must be writeable
+  CARGO_HOME = "$TMPDIR";
+
   # We need rust to build rust. If we don't provide it, configure will try to download it.
```

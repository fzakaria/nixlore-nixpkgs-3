From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/61] postgresqlPackages: enable LLVM JIT by default on PostgreSQL 11+
Date: Tue, 10 Apr 2018 18:24:29 +0000
Message-ID: <38698.patch.0ca1defc2e58@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/0ca1defc2e58cfbda2208c7c40ad0905867107f6
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns on JIT support by default for PostgreSQL 11-compatible
packages, now that most of the problems are fixed:

  1) Closure sizes don't include Clang, only LLVM,
  2) libpq clients don't suffer bloat from libLLVM.so dependencies,
  3) PGXS support is improved, so hand-written installPhases are
     mostly not needed, making it much more viable to ship bitcode
     for 3rd party extensions.

As a side note, this change also should not impact the nixos-small
channel builds very much (I hope), because those already have LLVM 6.0
in their closure, by way of QEMU/mesa packages.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 3b7a5774541f..09876fd21e5e 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -1,11 +1,10 @@
 { stdenv, lib, fetchurl, makeWrapper
 , glibc, zlib, readline, libossp_uuid, openssl, libxml2, tzdata, systemd
 
-# Gate JIT support right now behind a flag; it increases closure size
-# dramatically due to the PostgreSQL build system requiring a hard dependency
-# on clang-wrapper (~140MB -> 1.4GB). This must be worked around before it can
-# be enabled by default by making clang-wrapper a build-time only dependency.
-, llvmPackages, enableJitSupport ? false
+# For now, keep JIT support behind a conditional flag, even though it is on by
+# default -- so we can turn all features (and impacts to closure size,
+# dependencies, etc) off easily, if we need to.
+, llvmPackages, enableJitSupport ? true
 }@deps:
 
 let

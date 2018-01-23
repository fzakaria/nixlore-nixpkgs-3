From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: disable stack test with glibc
Date: Tue, 23 Jan 2018 21:57:54 +0000
Message-ID: <34205.patch.563e39f59505@nixpkgs.nixlore.dev>
In-Reply-To: <34205@nixpkgs.nixlore.dev>
References: <34205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34205/commits/563e39f59505c6713d98ac6c21e69e984e64a524
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #34189
---
 pkgs/development/compilers/rust/rustc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index a7eeb5c0bcef..ac57f2df508c 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -101,6 +101,10 @@ stdenv.mkDerivation {
     # Useful debugging parameter
     # export VERBOSE=1
   ''
+  + optionalString (stdenv ? glibc) ''
+    # Disable failing test because of glibc-2.25 patch.
+    rm -vr src/test/run-pass/out-of-stack.rs
+  ''
   + optionalString stdenv.isDarwin ''
     # Disable all lldb tests.
     # error: Can't run LLDB test because LLDB's python path is not set

From: "robmike" <mike-github@stigmergia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Install racer.el
Date: Sat, 24 Jan 2015 02:12:36 +0000
Message-ID: <5925.patch.9d6bad0b9e0e@nixpkgs.nixlore.dev>
In-Reply-To: <5925@nixpkgs.nixlore.dev>
References: <5925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5925/commits/9d6bad0b9e0efab9b8d42981fc258dd84e7dade8
X-GitHub-Login: robmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/racer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/racer/default.nix b/pkgs/development/tools/rust/racer/default.nix
index 7c441b373af8..d07f7fd28e93 100644
--- a/pkgs/development/tools/rust/racer/default.nix
+++ b/pkgs/development/tools/rust/racer/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp -p target/release/racer $out/bin/
     wrapProgram $out/bin/racer --set RUST_SRC_PATH "${rustc.src}/src"
+    install -d $out/share/emacs/site-lisp
+    install "editors/"*.el $out/share/emacs/site-lisp
   '';
 
   meta = with stdenv.lib; {

From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rust: Add hashes for i686-darwin
Date: Wed, 30 Jul 2014 22:26:23 +0000
Message-ID: <3412.patch.a510e024b6d3@nixpkgs.nixlore.dev>
In-Reply-To: <3412@nixpkgs.nixlore.dev>
References: <3412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3412/commits/a510e024b6d3540ba4d8764631a642a94b52ee54
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/0.11.nix   | 2 ++
 pkgs/development/compilers/rust/common.nix | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/rust/0.11.nix b/pkgs/development/compilers/rust/0.11.nix
index c2696bae922b..1c3b09b0985a 100644
--- a/pkgs/development/compilers/rust/0.11.nix
+++ b/pkgs/development/compilers/rust/0.11.nix
@@ -20,6 +20,8 @@ let snapshot = if stdenv.system == "i686-linux"
       then "84339ea0f796ae468ef86797ef4587274bec19ea"
       else if stdenv.system == "x86_64-linux"
       then "bd8a6bc1f28845b7f4b768f6bfa06e7fbdcfcaae"
+      else if stdenv.system == "i686-darwin"
+      then "3f25b2680efbab16ad074477a19d49dcce475977"
       else if stdenv.system == "x86_64-darwin"
       then "4a8c2e1b7634d73406bac32a1a97893ec3ed818d"
       else abort "no-snapshot for platform ${stdenv.system}";
diff --git a/pkgs/development/compilers/rust/common.nix b/pkgs/development/compilers/rust/common.nix
index 4ba6f159b4ce..b190b937dda2 100644
--- a/pkgs/development/compilers/rust/common.nix
+++ b/pkgs/development/compilers/rust/common.nix
@@ -7,6 +7,8 @@
     then "linux-i386"
     else if stdenv.system == "x86_64-linux"
     then "linux-x86_64"
+    else if stdenv.system == "i686-darwin"
+    then "macos-i386"
     else if stdenv.system == "x86_64-darwin"
     then "macos-x86_64"
     else abort "no snapshot to boostrap for this platform (missing platform url suffix)";
@@ -15,6 +17,8 @@
     then "i686-unknown-linux-gnu"
     else if stdenv.system == "x86_64-linux"
     then "x86_64-unknown-linux-gnu"
+    else if stdenv.system == "i686-darwin"
+    then "i686-apple-darwin"
     else if stdenv.system == "x86_64-darwin"
     then "x86_64-apple-darwin"
     else abort "no snapshot to boostrap for this platform (missing target triple";

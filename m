From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] build-fhs-*: prefer local build
Date: Sun, 08 Feb 2015 19:22:01 +0000
Message-ID: <6237.patch.3500978b8fa4@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/3500978b8fa4410fa98b5213f21ab9912cc7b880
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-chrootenv/default.nix | 3 ++-
 pkgs/build-support/build-fhs-chrootenv/env.nix     | 1 +
 pkgs/build-support/build-fhs-userenv/default.nix   | 3 ++-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-fhs-chrootenv/default.nix b/pkgs/build-support/build-fhs-chrootenv/default.nix
index 8f24ab5e63c7..461f4762aba6 100644
--- a/pkgs/build-support/build-fhs-chrootenv/default.nix
+++ b/pkgs/build-support/build-fhs-chrootenv/default.nix
@@ -11,7 +11,8 @@ let
   name = env.pname;
 
 in stdenv.mkDerivation {
-  name         = "${name}-chrootenv";
+  name = "${name}-chrootenv";
+  preferLocalBuild = true;
   buildCommand = ''
     mkdir -p $out/bin
     cd $out/bin
diff --git a/pkgs/build-support/build-fhs-chrootenv/env.nix b/pkgs/build-support/build-fhs-chrootenv/env.nix
index 12c0fff7510a..b810adefab16 100644
--- a/pkgs/build-support/build-fhs-chrootenv/env.nix
+++ b/pkgs/build-support/build-fhs-chrootenv/env.nix
@@ -170,6 +170,7 @@ in nixpkgs.stdenv.mkDerivation {
     cd $out
     ${if isMultiBuild then extraBuildCommandsMulti else ""}
   '';
+  preferLocalBuild = true;
   passthru = {
     pname = name;
   };
diff --git a/pkgs/build-support/build-fhs-userenv/default.nix b/pkgs/build-support/build-fhs-userenv/default.nix
index b3bbc19dda80..57864b4934bb 100644
--- a/pkgs/build-support/build-fhs-userenv/default.nix
+++ b/pkgs/build-support/build-fhs-userenv/default.nix
@@ -15,8 +15,9 @@ let
   };
 
 in stdenv.mkDerivation {
-  name         = "${name}-userenv";
+  name = "${name}-userenv";
   buildInputs = [ ruby ];
+  preferLocalBuild = true;
   buildCommand = ''
     mkdir -p $out/bin
     cat > $out/bin/${name} <<EOF

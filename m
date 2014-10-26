From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/71] fix hub
Date: Sun, 26 Oct 2014 20:11:38 +0000
Message-ID: <4677.patch.e51afe5e7cd9@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/e51afe5e7cd97d59551695bd6f4ee1aeff6a1bb6
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/default.nix            | 2 +-
 .../version-management/git-and-tools/hub/default.nix        | 6 +++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index b90829c3330d..975545d3451e 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -73,7 +73,7 @@ rec {
   };
 
   hub = import ./hub {
-    inherit (rubyPackages) rake;
+    inherit buildRubyGem;
     inherit stdenv fetchurl groff makeWrapper;
   };
 
diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
index 8d578c2b4660..abb2db5f1a70 100644
--- a/pkgs/applications/version-management/git-and-tools/hub/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hub/default.nix
@@ -1,5 +1,9 @@
-{ stdenv, fetchurl, groff, rake, makeWrapper }:
+{ stdenv, fetchurl, groff, buildRubyGem, makeWrapper }:
 
+let rake = buildRubyGem {
+  name = "rake-10.3.2";
+  sha256 = "0nvpkjrpsk8xxnij2wd1cdn6arja9q11sxx4aq4fz18bc6fss15m";
+}; in
 stdenv.mkDerivation rec {
   name = "hub-${version}";
   version = "1.12.2";

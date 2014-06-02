From: "vi" <me@vikramverma.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] s3cmd-1.5-pre-81e3842f7a: Use more precise naming convention.
Date: Mon, 02 Jun 2014 08:09:58 +0000
Message-ID: <2809.patch.db7be30172bd@nixpkgs.nixlore.dev>
In-Reply-To: <2809@nixpkgs.nixlore.dev>
References: <2809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2809/commits/db7be30172bd6ec9d46fb1c7dd26310e193ba937
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/s3cmd/git.nix | 2 +-
 pkgs/top-level/all-packages.nix     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/s3cmd/git.nix b/pkgs/tools/networking/s3cmd/git.nix
index b6019c7eda12..6193137c8d41 100644
--- a/pkgs/tools/networking/s3cmd/git.nix
+++ b/pkgs/tools/networking/s3cmd/git.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchgit, pythonPackages }:
 
 pythonPackages.buildPythonPackage rec {
-  name = "s3cmd_git";
+  name = "s3cmd-1.5-pre-81e3842f7a";
 
   src  = fetchgit {
     url    = "https://github.com/s3tools/s3cmd.git";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc7e4fcd67d5..13cf41ade4d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1962,7 +1962,7 @@ let
 
   s3cmd = callPackage ../tools/networking/s3cmd { };
 
-  s3cmd_git = callPackage ../tools/networking/s3cmd/git.nix { };
+  s3cmd_15_pre_81e3842f7a = callPackage ../tools/networking/s3cmd/git.nix { };
 
   s3sync = callPackage ../tools/networking/s3sync {
     ruby = ruby18;

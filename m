From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] b2: delete in favor of backblaze-b2
Date: Sun, 06 Mar 2016 17:29:46 +0000
Message-ID: <13716.patch.0f2011c76c00@nixpkgs.nixlore.dev>
In-Reply-To: <13716@nixpkgs.nixlore.dev>
References: <13716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13716/commits/0f2011c76c002ffadf31256dc2090b9bb4813fc1
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/b2/default.nix | 24 ------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/tools/backup/b2/default.nix

diff --git a/pkgs/tools/backup/b2/default.nix b/pkgs/tools/backup/b2/default.nix
deleted file mode 100644
index 023b4af83989..000000000000
--- a/pkgs/tools/backup/b2/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ fetchFromGitHub, pythonPackages, stdenv }:
-
-pythonPackages.buildPythonPackage rec {
-  name = "b2-${version}";
-  namePrefix = "";
-  version = "0.4.4";
-
-  src = fetchFromGitHub {
-    owner = "Backblaze";
-    repo = "B2_Command_Line_Tool";
-    rev = "v${version}";
-    sha256 = "1g9j5s69w6n70nb18rvx3gm9f4gi1vis23ib8rn2v1khv6z2acqp";
-  };
-
-  pythonPath = [ pythonPackages.six ];
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/Backblaze/B2_Command_Line_Tool;
-    description = "CLI for accessing Backblaze's B2 Cloud Storage";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ hrdinka ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdf33826779f..43c001919fe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1009,8 +1009,6 @@ let
 
   asynk = callPackage ../tools/networking/asynk { };
 
-  b2 = callPackage ../tools/backup/b2 { };
-
   bacula = callPackage ../tools/backup/bacula { };
 
   bareos = callPackage ../tools/backup/bareos { };

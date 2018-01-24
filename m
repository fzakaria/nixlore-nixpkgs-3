From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Explaining why the tests are disabled
Date: Wed, 24 Jan 2018 13:42:14 +0000
Message-ID: <34225.patch.9c4c567509c7@nixpkgs.nixlore.dev>
In-Reply-To: <34225@nixpkgs.nixlore.dev>
References: <34225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34225/commits/9c4c567509c7eb42616401e13633911c64a3758a
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/pyrseas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/database/pyrseas/default.nix b/pkgs/development/tools/database/pyrseas/default.nix
index 2fdcea49992f..ed958d544e50 100644
--- a/pkgs/development/tools/database/pyrseas/default.nix
+++ b/pkgs/development/tools/database/pyrseas/default.nix
@@ -10,6 +10,7 @@ let
       rev = "26c1490e4f32e4b5b925e5b82014ad106ba5b057";
       sha256 = "09r4idk5kmqi3yig7ip61r6js8blnmac5n4q32cdcbp1rcwzdn6z";
     };
+    # The tests are impure (they try to access a PostgreSQL server)
     doCheck = false;
     propagatedBuildInputs = [
       python2Packages.psycopg2
@@ -27,6 +28,7 @@ python2Packages.buildPythonPackage rec {
     rev = "2e9be763e61168cf20d28bd69010dc5875bd7b97";
     sha256 = "1h9vahplqh0rzqjsdq64qqar6hj1bpbc6nl1pqwwgca56385br8r";
   };
+  # The tests are impure (they try to access a PostgreSQL server)
   doCheck = false;
   propagatedBuildInputs = [
     python2Packages.psycopg2

From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] certbot: 0.31.0 -> 0.34.2
Date: Thu, 09 May 2019 17:50:07 +0000
Message-ID: <61203.patch.3da5479d982b@nixpkgs.nixlore.dev>
In-Reply-To: <61203@nixpkgs.nixlore.dev>
References: <61203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61203/commits/3da5479d982b43d88cf78a4323982f241cfae888
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(also python3Packages.acme, same source)

Notes for releases I've used along the way, FWIW:

https://github.com/certbot/certbot/blob/v0.32.0/CHANGELOG.md
https://github.com/certbot/certbot/blob/v0.33.1/CHANGELOG.md
https://github.com/certbot/certbot/blob/v0.34.0/CHANGELOG.md
https://github.com/certbot/certbot/blob/v0.34.1/CHANGELOG.md
https://github.com/certbot/certbot/blob/v0.34.2/CHANGELOG.md

* add pytest dep
* add pyyaml dep
* disable tests, failure trying to invoke 'docker'
---
 pkgs/tools/admin/certbot/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
index 782af149ed6a..a9505bcc46f9 100644
--- a/pkgs/tools/admin/certbot/default.nix
+++ b/pkgs/tools/admin/certbot/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "certbot";
-  version = "0.31.0";
+  version = "0.34.2";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "0rwjxmkpicyc9a5janvj1lfi430nq6ha94nyfgp11ds9fyydbh1s";
+    sha256 = "0658awigjxih5j0snrs8iwazhviw9ivq6pib7sy0939haigqf32f";
   };
 
   propagatedBuildInputs = with python3Packages; [
@@ -40,7 +40,8 @@ python3Packages.buildPythonApplication rec {
     done
   '';
 
-  doCheck = !stdenv.isDarwin; # On Hydra Darwin tests fail with "Too many open files".
+  checkInputs = with python3Packages; [ pytest pyyaml ];
+  doCheck = false /* integration tests want 'docker', not sure how to disable */ && !stdenv.isDarwin; # On Hydra Darwin tests fail with "Too many open files".
 
   meta = with stdenv.lib; {
     homepage = src.meta.homepage;

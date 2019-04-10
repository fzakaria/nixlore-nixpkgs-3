From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snakemake: 5.2.2 -> 5.4.4
Date: Wed, 10 Apr 2019 18:19:51 +0000
Message-ID: <59273.patch.c321b64b3fcb@nixpkgs.nixlore.dev>
In-Reply-To: <59273@nixpkgs.nixlore.dev>
References: <59273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59273/commits/c321b64b3fcbc34b0037a57ce693d43fe0dfc388
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/snakemake/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/snakemake/default.nix b/pkgs/applications/science/misc/snakemake/default.nix
index 6f04d436877f..751f3c3aebe3 100644
--- a/pkgs/applications/science/misc/snakemake/default.nix
+++ b/pkgs/applications/science/misc/snakemake/default.nix
@@ -5,13 +5,14 @@
 
 python.buildPythonPackage rec {
   pname = "snakemake";
-  version = "5.2.2";
+  version = "5.4.4";
 
   propagatedBuildInputs = with python; [
     appdirs
     ConfigArgParse
     datrie
     docutils
+    GitPython
     jsonschema
     pyyaml
     ratelimiter
@@ -21,7 +22,7 @@ python.buildPythonPackage rec {
 
   src = python.fetchPypi {
     inherit pname version;
-    sha256 = "adffe7e24b4a613a9e8bf0a2a320b3cea236d86afb9132bb0bbbc08b8e35a3a3";
+    sha256 = "157323e0e1be34302edbbf399b2acbe25a4291bceffd47a0469963a970c9375f";
   };
 
   doCheck = false; # Tests depend on Google Cloud credentials at ${HOME}/gcloud-service-key.json

From: "Kai Wohlfahrt" <kai@prodo.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scikitlearn: disable tests on aarch64
Date: Mon, 12 Nov 2018 12:07:45 +0000
Message-ID: <50266.patch.e8e54ab3a3ea@nixpkgs.nixlore.dev>
In-Reply-To: <50266@nixpkgs.nixlore.dev>
References: <50266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50266/commits/e8e54ab3a3ea8c45450419c618550c8cf6fad3a2
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikitlearn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
index 320f559bf8b0..c6cd2efcc2fe 100644
--- a/pkgs/development/python-modules/scikitlearn/default.nix
+++ b/pkgs/development/python-modules/scikitlearn/default.nix
@@ -20,6 +20,7 @@ buildPythonPackage rec {
 
   LC_ALL="en_US.UTF-8";
 
+  doCheck = !stdenv.isAarch64;
   # Skip test_feature_importance_regression - does web fetch
   checkPhase = ''
     cd $TMPDIR

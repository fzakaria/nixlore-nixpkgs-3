From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] re2: enable check, installCheck
Date: Sat, 01 Jun 2019 01:31:57 +0000
Message-ID: <62335.patch.6a1ade5fcabe@nixpkgs.nixlore.dev>
In-Reply-To: <62335@nixpkgs.nixlore.dev>
References: <62335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62335/commits/6a1ade5fcabe04875899acbc1fbea715f115f914
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/re2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
index 2f2cb10cce7f..a6a5fbed4fc5 100644
--- a/pkgs/development/libraries/re2/default.nix
+++ b/pkgs/development/libraries/re2/default.nix
@@ -17,6 +17,13 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile  --replace "SED_INPLACE=sed -i '''" "SED_INPLACE=sed -i"
   '';
 
+  preCheck = "patchShebangs runtests";
+  doCheck = true;
+  checkTarget = "test";
+
+  doInstallCheck = true;
+  installCheckTarget = "testinstall";
+
   meta = {
     homepage = https://github.com/google/re2;
     description = "An efficient, principled regular expression library";

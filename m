From: "Gregor Kleen" <gkleen@yggdrasil.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Disable nitpick unless using python 2.7
Date: Thu, 02 Mar 2017 13:39:58 +0000
Message-ID: <23389.patch.c7681c132339@nixpkgs.nixlore.dev>
In-Reply-To: <23389@nixpkgs.nixlore.dev>
References: <23389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23389/commits/c7681c132339ba8ffa97ac835a93ab33fdc1c226
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/nitpick/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/nitpick/default.nix b/pkgs/applications/version-management/nitpick/default.nix
index ce130233b733..cd3b4b3eabc6 100644
--- a/pkgs/applications/version-management/nitpick/default.nix
+++ b/pkgs/applications/version-management/nitpick/default.nix
@@ -1,6 +1,7 @@
 { fetchFromGitHub
 , buildPythonPackage
 , stdenv
+, isPy27
 }:
 
 buildPythonPackage rec {
@@ -9,6 +10,7 @@ buildPythonPackage rec {
   name = "${pname}-${version}";
 
   format = "other";
+  disabled = !isPy27;
   
   src = fetchFromGitHub {
     owner = "travisb-ca";

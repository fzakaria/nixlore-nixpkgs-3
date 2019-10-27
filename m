From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python.pkgs.cryptography: fix build
Date: Sun, 27 Oct 2019 10:50:02 +0000
Message-ID: <72074.patch.ebab7e9dde9f@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/ebab7e9dde9f213abd8efb5f32192f65e9aa80b9
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 8d655de97b89..c14ca639f3a8 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -15,6 +15,7 @@
 , iso8601
 , pytz
 , hypothesis
+, ipaddress
 }:
 
 buildPythonPackage rec {
@@ -33,6 +34,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     packaging
     six
+    ipaddress
   ] ++ stdenv.lib.optional (!isPyPy) cffi;
 
   checkInputs = [

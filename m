From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python.pkgs.cryptography: fix missing dep
Date: Sun, 27 Oct 2019 10:50:14 +0000
Message-ID: <72074.patch.143f3908752b@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/143f3908752b12113d5afe6c011859d356b2754d
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index c14ca639f3a8..c0729d9351f9 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -16,6 +16,7 @@
 , pytz
 , hypothesis
 , ipaddress
+, enum34
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     packaging
     six
     ipaddress
+    enum34
   ] ++ stdenv.lib.optional (!isPyPy) cffi;
 
   checkInputs = [

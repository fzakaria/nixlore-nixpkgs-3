From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.johnnycanencrypt: pin to nettle_3
Date: Sat, 12 Dec 2026 15:19:40 +0000
Message-ID: <601400.patch.aea283a6834e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/aea283a6834e1555b89f86bcea62099eea633f04
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151940.U3GiBs0Cndlf8zfzSEW9EMaN7uvhjn-pbL0oEyGz-Uo@z>

---
 pkgs/development/python-modules/johnnycanencrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
index 17348ed902ac..8fd0b2fcc434 100644
--- a/pkgs/development/python-modules/johnnycanencrypt/default.nix
+++ b/pkgs/development/python-modules/johnnycanencrypt/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   httpx,
   libiconv,
-  nettle,
+  nettle_3,
   pcsclite,
   pkg-config,
   pytestCheckHook,
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   ]);
 
   buildInputs = [
-    nettle
+    nettle_3 # needed for sequoia-openpgp crate, which uses nettle backend by default and does not yet support nettle 4.x
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [

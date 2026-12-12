From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] meli: pin to nettle_3
Date: Sat, 12 Dec 2026 15:19:38 +0000
Message-ID: <601400.patch.b03e9e6b5a1a@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/b03e9e6b5a1a0275b6571a3c95738739023e30c5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151938.kHbJiP5ZAQcarpA2gCZJg6zqOu2hoS_ls1ec82wcKnw@z>

---
 pkgs/by-name/me/meli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meli/package.nix b/pkgs/by-name/me/meli/package.nix
index 9032a7f66bf3..4f435aeadbe1 100644
--- a/pkgs/by-name/me/meli/package.nix
+++ b/pkgs/by-name/me/meli/package.nix
@@ -18,7 +18,7 @@
   openssl,
   dbus,
   sqlite,
-  nettle,
+  nettle_3,
 
   # runtime deps
   gpgme,
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage rec {
     openssl
     dbus
     sqlite
-    nettle
+    nettle_3 # nettle-sys crate does not support nettle 4, https://git.meli-email.org/meli/meli/src/commit/0054c817de8f7e8c2787df3cd0b52fe56b92df14/melib/Cargo.toml#L72
   ];
 
   nativeCheckInputs = [

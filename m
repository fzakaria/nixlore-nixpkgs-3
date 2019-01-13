From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fetchArchive: allow to omit `inputs` for unpackers in stdenv
Date: Sun, 13 Jan 2019 15:33:03 +0000
Message-ID: <53879.patch.296fe16211af@nixpkgs.nixlore.dev>
In-Reply-To: <53879@nixpkgs.nixlore.dev>
References: <53879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53879/commits/296fe16211afd76442d81c45a29dffd6e6e70b24
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetch-archive/default.nix | 2 +-
 pkgs/top-level/all-packages.nix              | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetch-archive/default.nix b/pkgs/build-support/fetch-archive/default.nix
index a530be917715..248471b20f30 100644
--- a/pkgs/build-support/fetch-archive/default.nix
+++ b/pkgs/build-support/fetch-archive/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }: { url, hash, inputs }:
+{ stdenv, fetchurl }: { url, hash, inputs ? [] }:
 
 (fetchurl {
   inherit url;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 545c07003172..fdcd3c2b511c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -232,7 +232,6 @@ in
        fetchArchive {
          url = https://github.com/NixOS/nix/archive/2.2.1.tar.gz;
          hash = "sha512-U8y9gVgvjowXZ/lTp7fxqRrWFbxZwrbS4LY95XduiM2plvhQ37rJ5TACo/PHStCILSvhzHG19UBZ1bWP62jEgQ==";
-         inputs = [];
        }
 
        fetchArchive {

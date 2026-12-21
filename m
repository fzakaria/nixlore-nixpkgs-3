From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muse-sounds-manager: 2.3.0.984 -> 2.3.3.1011
Date: Mon, 21 Dec 2026 11:39:31 +0000
Message-ID: <605460.patch.bc0af6e1faa4@nixpkgs.nixlore.dev>
In-Reply-To: <605460@nixpkgs.nixlore.dev>
References: <605460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605460/commits/bc0af6e1faa4a8ced269490995b45624d4fc4473
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221113931.XIDyelWPYPbsNui8B6VW1yPX7AwB4uMq0XhBI7ScQt4@z>

Muse Sounds Manager tarball is now signed since 2.3.2. This commit also add signature verification into the derivation.

Changelog: https://support.musehub.com/en/articles/15070607-changelog#h_191c35b1c4
---
 .../mu/muse-sounds-manager/package.nix        | 39 ++++++++++++++++---
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 4575a78b0d27..4dc5928f29ff 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -13,17 +13,46 @@
   libice,
   libsm,
   openssl,
+  gnupg,
 }:
 
+let
+  publicKeys = {
+    "55E56E87253268905D61554226EF34113E338109" = fetchurl {
+      url = "https://web.archive.org/web/20261221103849if_/https://muse-cdn.com/muse-sounds-manager-signing-key.asc";
+      hash = "sha256-qevQ619xMJLkwFoJYitErQx3PImhVqUmA+VSWBHgpXQ=";
+    };
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "muse-sounds-manager";
-  version = "2.3.0.984";
+  version = "2.3.3.1011";
 
-  # Permalink from https://support.musehub.com/en/articles/15070607-changelog
-  src = fetchurl {
+  # Permalinks from https://support.musehub.com/en/articles/15070607-changelog
+  src = fetchurl (srcFinalAttrs: {
     url = "https://muse-cdn.com/muse-sounds-manager/Muse_Sounds_Manager_x64_${finalAttrs.version}.tar.gz";
-    hash = "sha256-oSHNt64RXqogzvwNrfgk/we8qCztnuVcBS8S2iWKUgQ=";
-  };
+    hash = "sha256-6O9FxUtNEpwm6xyEmCtwf2sHlvkcglqHUG9V9WHToYM=";
+
+    nativeBuildInputs = [ gnupg ];
+    downloadToTemp = true;
+
+    derivationArgs = {
+      signature = fetchurl {
+        url = "https://muse-cdn.com/muse-sounds-manager/Muse_Sounds_Manager_x64_${finalAttrs.version}.tar.gz.asc";
+        hash = "sha256-4keTohaVfQwn+S4UYWnyaXlT69qooSJnvGOEcw/1fOU=";
+      };
+    };
+
+    postFetch = ''
+      pushd $(mktemp -d)
+      export GNUPGHOME=./gnupg
+      mkdir -m 700 -p $GNUPGHOME
+      gpg --import ${publicKeys."55E56E87253268905D61554226EF34113E338109"}
+      gpg --batch --verify ${srcFinalAttrs.signature} $downloadedFile
+      popd
+      mv $downloadedFile $out
+    '';
+  });
 
   nativeBuildInputs = [
     autoPatchelfHook

From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] google-cloud-sdk: remove tests directories
Date: Wed, 05 Feb 2020 02:02:11 +0000
Message-ID: <79250.patch.dbaafbbf73ef@nixpkgs.nixlore.dev>
In-Reply-To: <79250@nixpkgs.nixlore.dev>
References: <79250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79250/commits/dbaafbbf73ef5aeb2fa7d5aea73bb32b9d78e4f3
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces output size by 4.5 MiB.
---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 959c854d6e75..fccd3d12acf4 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -78,6 +78,9 @@ in stdenv.mkDerivation rec {
     # nixpkgs instead.
     rm -r $out/google-cloud-sdk/platform/gsutil/third_party/crcmod \
           $out/google-cloud-sdk/platform/gsutil/third_party/crcmod_osx
+
+    # remove tests and test data
+    find $out -name tests -type d -exec rm -rf '{}' +
   '';
 
   meta = with stdenv.lib; {

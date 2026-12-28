From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libiconvReal: add separate dev output
Date: Mon, 28 Dec 2026 15:13:33 +0000
Message-ID: <608530.patch.013cc8e65e1e@nixpkgs.nixlore.dev>
In-Reply-To: <608530@nixpkgs.nixlore.dev>
References: <608530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608530/commits/013cc8e65e1e82d004f95bf68261b9a12dcdc511
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages expect `libiconv.dev` to be an actual output. While they
should probably be using `lib.getDev` or `lib.getInclude`, it is easier
to add the output than to correct every usage of `libiconv.dev`. It also
avoids breaking out of tree users who expect separate outputs.
---
 pkgs/development/libraries/libiconv/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 7bfe922d722c..1063a2975d32 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -22,6 +22,11 @@ stdenv'.mkDerivation (finalAttrs: {
   pname = "libiconv";
   version = "1.19";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchurl {
     url = "mirror://gnu/libiconv/libiconv-${finalAttrs.version}.tar.gz";
     hash = "sha256-iN2WqMBGTsoUT8eRrmDNMc2O54Mh5nOX4l/AlcShmqY=";

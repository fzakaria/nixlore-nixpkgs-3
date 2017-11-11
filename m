From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] make-disk-image: embed compression switch into the format name
Date: Sat, 11 Nov 2017 19:57:49 +0000
Message-ID: <31535.patch.27f5cc959bd3@nixpkgs.nixlore.dev>
In-Reply-To: <31535@nixpkgs.nixlore.dev>
References: <31535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31535/commits/27f5cc959bd3beb93352f65c0ce0d4f7aa4f63f8
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index c2a5415d1b2a..226817cf6a7f 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -33,17 +33,17 @@
 
 , name ? "nixos-disk-image"
 
-, # Disk image format, one of qcow2, vpc, raw.
+, # Disk image format, one of qcow2, qcow2-compressed, vpc, raw.
   format ? "raw"
-
-, # Whether to compress the image, applicable only when the format is qcow2.
-  compressed ? false
 }:
 
 with lib;
 
-let
-  compress = optionalString compressed (assert format == "qcow2"; "-c");
+let format' = format; in let
+
+  format = if (format' == "qcow2-compressed") then "qcow2" else format;
+
+  compress = optionalString (format' == "qcow2-compressed") "-c";
 
   filename = "nixos." + {
     qcow2 = "qcow2";

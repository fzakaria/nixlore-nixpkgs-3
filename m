From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: add patch for CVE-2019-18197
Date: Sun, 10 Nov 2019 13:32:26 +0000
Message-ID: <73161.patch.3ba611fa17cb@nixpkgs.nixlore.dev>
In-Reply-To: <73161@nixpkgs.nixlore.dev>
References: <73161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73161/commits/3ba611fa17cbea3abcbe02d6c9da78a3fbbff5a5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rather than just bumping to 1.1.34 because it appears to be a little
broken: https://gitlab.gnome.org/GNOME/libxslt/issues/22
---
 pkgs/development/libraries/libxslt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index ed77a1873a80..85a3a3e677f2 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -33,6 +33,11 @@ stdenv.mkDerivation rec {
       name = "CVE-2019-13118.patch";
       sha256 = "0bglz9m9sh2vi50qxcm06iqrazw3h45ycgxnp15iankq95z283iq";
     })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/libxslt/commit/2232473733b7313d67de8836ea3b29eec6e8e285.patch";
+      name = "CVE-2019-18197.patch";
+      sha256 = "05izqkn6yxspxskfbw08927j65ar58q0y2dfhqvzkvvv5qzpy1ks";
+    })
   ];
 
   outputs = [ "bin" "dev" "out" "man" "doc" ] ++ stdenv.lib.optional pythonSupport "py";

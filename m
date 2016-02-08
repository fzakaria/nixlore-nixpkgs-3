From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sane: *really* fix udev error
Date: Mon, 08 Feb 2016 23:15:13 +0000
Message-ID: <12883.patch.71d01db76fa5@nixpkgs.nixlore.dev>
In-Reply-To: <12883@nixpkgs.nixlore.dev>
References: <12883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12883/commits/71d01db76fa5c4e62417382e27f6a89f0f8a60a0
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

\#12874 tried to patch out the literal /bin/sh, but an additional space
sneaked in.
---
 pkgs/applications/graphics/sane/backends/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/sane/backends/generic.nix b/pkgs/applications/graphics/sane/backends/generic.nix
index 2ee5e1ddcf51..e457ba29d975 100644
--- a/pkgs/applications/graphics/sane/backends/generic.nix
+++ b/pkgs/applications/graphics/sane/backends/generic.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     cp tools/udev/libsane.rules $out/etc/udev/rules.d/49-libsane.rules
     # the created 49-libsane references /bin/sh
     substituteInPlace $out/etc/udev/rules.d/49-libsane.rules \
-      -- replace "RUN+=\"/bin/sh" "RUN+=\"${stdenv.shell}"
+      --replace "RUN+=\"/bin/sh" "RUN+=\"${stdenv.shell}"
 
     substituteInPlace $out/lib/libsane.la \
       --replace "-ljpeg" "-L${libjpeg}/lib -ljpeg"

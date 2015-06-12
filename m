From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] added renoise meta
Date: Fri, 12 Jun 2015 13:14:33 +0000
Message-ID: <8309.patch.2eb3a824d18d@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/2eb3a824d18da497ce48b767ed8e6bf2cc7cd6c1
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/renoise/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
index 9a84feb13f75..0d4929aba3ba 100644
--- a/pkgs/applications/audio/renoise/default.nix
+++ b/pkgs/applications/audio/renoise/default.nix
@@ -37,6 +37,12 @@ let
         mv $out/AudioPluginServer_x86_64 $out/lib/
         cp renoise $out/renoise
       '';
+
+      meta = {
+        description = "modern tracker-based DAW";
+        homepage = http://www.renoise.com/;
+        license = stdenv.lib.licenses.unfree;
+      };
     };
   # fill the base derivation's resource directory up with 
   # the necessary library files, patch the binary, and make a caller

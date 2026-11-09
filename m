From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] nori: format architecture-specific Skia selection
Date: Mon, 09 Nov 2026 19:17:10 +0000
Message-ID: <585652.patch.f1e44a73986a@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/f1e44a73986aaf43dbde2c86170f6e3b22d3f4f9
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191710.0dA3mq28aIRdl9P0SWlNdeLEGUtDtEHhpz7PvX-N6sY@z>

---
 pkgs/by-name/no/nori/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
index 76839f1b75aa..9699cc2a4e07 100644
--- a/pkgs/by-name/no/nori/package.nix
+++ b/pkgs/by-name/no/nori/package.nix
@@ -62,8 +62,9 @@ let
     };
   };
 
-  skia = skiaBinaries.${stdenv.hostPlatform.system} or
-    (throw "nori has no prebuilt Skia archive for ${stdenv.hostPlatform.system}");
+  skia =
+    skiaBinaries.${stdenv.hostPlatform.system}
+      or (throw "nori has no prebuilt Skia archive for ${stdenv.hostPlatform.system}");
 
   skiaTarball = fetchurl {
     url = "https://github.com/rust-skia/skia-binaries/releases/download/${skiaVersion}/skia-binaries-${skia.key}.tar.gz";

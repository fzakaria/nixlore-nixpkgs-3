From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/92] evince: enable tests
Date: Fri, 18 Dec 2026 20:43:47 +0000
Message-ID: <604396.patch.efbc08e3d3c2@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/efbc08e3d3c2fd7deab26390fa171097e2618594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9de681cd204d4494f91379df06ea1fc1e2136f11)
---
 pkgs/by-name/ev/evince/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ev/evince/package.nix b/pkgs/by-name/ev/evince/package.nix
index 1da1736e26bd..baf21b6053a9 100644
--- a/pkgs/by-name/ev/evince/package.nix
+++ b/pkgs/by-name/ev/evince/package.nix
@@ -126,6 +126,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-DHAVE_STDLIB_H"
   ];
 
+  doCheck = true;
+
+  preCheck = ''
+    export XDG_DATA_DIRS="${shared-mime-info}/share:$XDG_DATA_DIRS"
+  '';
+
   postInstall = ''
     substituteInPlace $out/share/thumbnailers/evince.thumbnailer \
       --replace-fail "TryExec=evince-thumbnailer" "TryExec=$out/bin/evince-thumbnailer" \

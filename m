From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rPackages.Rhdf5lib: avoid vendored libraries
Date: Tue, 29 Dec 2026 21:11:26 +0000
Message-ID: <609123.patch.f637df17dd28@nixpkgs.nixlore.dev>
In-Reply-To: <609123@nixpkgs.nixlore.dev>
References: <609123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609123/commits/f637df17dd289dcd757768a7b904ecee104f080d
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229211126.4KTk7e_4eSQihui-MflZB_ZskDfKEK0haJ0zvV0umSc@z>

The build system upstream was reworked and our previous patches are no
longer sufficient to avoid using the vendored libraries.
---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 65f592449404..5fa7793aa973 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2588,6 +2588,14 @@ let
         ];
         patches = [ ./patches/Rhdf5lib.patch ];
         passthru.hdf5 = hdf5;
+        postPatch = ''
+          echo > tools/hdf5_setup.R
+          echo > tools/libaec_setup.R
+          substituteInPlace R/zzz.R \
+            --replace-fail \
+              'settings_file <- system.file("lib", "libhdf5.settings", package="Rhdf5lib", mustWork=TRUE)' \
+              'settings_file <- "${lib.getLib hdf5}/lib/libhdf5.settings"'
+        '';
       });
 
     Rhisat2 = old.Rhisat2.overrideAttrs (attrs: {

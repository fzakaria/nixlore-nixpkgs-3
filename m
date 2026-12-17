From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] evince: enable tests
Date: Thu, 17 Dec 2026 21:19:43 +0000
Message-ID: <603935.patch.c429da85b4a9@nixpkgs.nixlore.dev>
In-Reply-To: <603935@nixpkgs.nixlore.dev>
References: <603935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603935/commits/c429da85b4a94c83471d77fd9639e03a56cb6303
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evince/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ev/evince/package.nix b/pkgs/by-name/ev/evince/package.nix
index 1da1736e26bd..a61935c43bed 100644
--- a/pkgs/by-name/ev/evince/package.nix
+++ b/pkgs/by-name/ev/evince/package.nix
@@ -36,6 +36,7 @@
   texlive,
   gst_all_1,
   gi-docgen,
+  python3,
   supportMultimedia ? true, # PDF multimedia
   withLibsecret ? true,
 }:
@@ -126,6 +127,12 @@ stdenv.mkDerivation (finalAttrs: {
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

From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduvpn-client: avoid double wrapping
Date: Wed, 23 Dec 2026 10:22:07 +0000
Message-ID: <606342.patch.d98d23b67d25@nixpkgs.nixlore.dev>
In-Reply-To: <606342@nixpkgs.nixlore.dev>
References: <606342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606342/commits/d98d23b67d259776fd835bae3d166a3972c6d89a
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduvpn-client/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index d0a389bce64c..8d68675eb032 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -43,6 +43,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pygobject3
   ];
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   postInstall = ''
     ln -s $out/${python3Packages.python.sitePackages}/eduvpn/data/share/ $out/share
   '';

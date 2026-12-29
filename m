From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.furo.passthru.web: enable strictDeps, enable structuredAttrs
Date: Tue, 29 Dec 2026 20:40:53 +0000
Message-ID: <609103.patch.4717c1fdcf2c@nixpkgs.nixlore.dev>
In-Reply-To: <609103@nixpkgs.nixlore.dev>
References: <609103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609103/commits/4717c1fdcf2cf74c78985258ec5146ab2ec06b33
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/furo/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/furo/default.nix b/pkgs/development/python-modules/furo/default.nix
index 1ad0b5b936e4..df0a2a55580c 100644
--- a/pkgs/development/python-modules/furo/default.nix
+++ b/pkgs/development/python-modules/furo/default.nix
@@ -75,6 +75,9 @@ let
       cp -rv scripts styles $out/
       popd
     '';
+
+    strictDeps = true;
+    __structuredAttrs = true;
   };
 
   web = if useWebNative then web-native else web-bin;

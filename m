From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.furo.passthru.web: enable strictDeps, enable structuredAttrs
Date: Tue, 29 Dec 2026 20:40:53 +0000
Message-ID: <609103.patch.04791e47f03d@nixpkgs.nixlore.dev>
In-Reply-To: <609103@nixpkgs.nixlore.dev>
References: <609103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609103/commits/04791e47f03de01046e3eb081bd4d5bd538566be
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

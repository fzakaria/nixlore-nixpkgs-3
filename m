From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] cavalcade: fix version for metadata check
Date: Tue, 29 Dec 2026 20:24:01 +0000
Message-ID: <609091.patch.3c11d66a2dc5@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/3c11d66a2dc5e3f83b8d1c600298becc473afd7b
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cavalcade/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cavalcade/package.nix b/pkgs/by-name/ca/cavalcade/package.nix
index 409572deb6a7..04efce26ef19 100644
--- a/pkgs/by-name/ca/cavalcade/package.nix
+++ b/pkgs/by-name/ca/cavalcade/package.nix
@@ -27,6 +27,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace cavalcade/cava.py \
       --replace-fail '"cava"' '"${cava}/bin/cava"'
+    substituteInPlace cavalcade/version.py \
+      --replace-fail '_FALLBACK_VERSION = "0.6"' '_FALLBACK_VERSION = "${finalAttrs.version}"'
   '';
 
   build-system = [ python3Packages.setuptools ];

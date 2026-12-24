From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] selinux-python: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:52 +0000
Message-ID: <606748.patch.5b429dd48001@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/5b429dd480019cd413b59043a78a43f658248e5a
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022252.nQU90ZzTfhSBKCb2-vnyyOOP_SVyN_uqBRrTOHBemOc@z>

---
 pkgs/by-name/se/selinux-python/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/selinux-python/package.nix b/pkgs/by-name/se/selinux-python/package.nix
index d49b2e5937ec..f34e8fac4f1a 100644
--- a/pkgs/by-name/se/selinux-python/package.nix
+++ b/pkgs/by-name/se/selinux-python/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "selinux-python";
-  version = "3.11";
+  version = "3.12.1";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/selinux-python-${finalAttrs.version}.tar.gz";
-    hash = "sha256-+FTX/meYHYDGEgZ+l8GAT2QanfzKLTi66z7+UreHU5g=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/selinux-python-${finalAttrs.version}.tar.gz";
+    hash = "sha256-bU39SJP1TGFE2w3hzWys/Jf3C9MOMSuGbd0hJeN9aVA=";
   };
 
   strictDeps = true;
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     selinuxPython3
     python3.pkgs.wrapPython
     python3.pkgs.build
+    python3.pkgs.wheel
     gettext
   ];
 

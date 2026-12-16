From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vdrsymbols: set __structuredAttrs, strictDeps
Date: Wed, 16 Dec 2026 23:16:12 +0000
Message-ID: <603447.patch.f13c111049a3@nixpkgs.nixlore.dev>
In-Reply-To: <603447@nixpkgs.nixlore.dev>
References: <603447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603447/commits/f13c111049a3298c5988e2e695887c54717f7997
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdrsymbols/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vd/vdrsymbols/package.nix b/pkgs/by-name/vd/vdrsymbols/package.nix
index fea9e9980ccf..e554475d6a79 100644
--- a/pkgs/by-name/vd/vdrsymbols/package.nix
+++ b/pkgs/by-name/vd/vdrsymbols/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vdrsymbols";
   version = "20100612";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "http://andreas.vdr-developer.org/fonts/download/vdrsymbols-ttf-${finalAttrs.version}.tgz";
     hash = "sha256-YxB+JcDkta5are+OQyP/WKDL0vllgn0m26bU9mQ3C/Q=";

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: enable structuredAttrs
Date: Sat, 26 Dec 2026 22:49:40 +0000
Message-ID: <607807.patch.5909d85ca7e3@nixpkgs.nixlore.dev>
In-Reply-To: <607807@nixpkgs.nixlore.dev>
References: <607807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607807/commits/5909d85ca7e398ad77b606f9f976e70dda2494a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 4bdd3ad65da4..10200f9bb794 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -450,6 +450,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     branch = majorMinor finalAttrs.version;
 

From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsoap: enable strictDeps, __structuredAttrs
Date: Thu, 24 Dec 2026 07:06:38 +0000
Message-ID: <606801.patch.0de9cf4138e1@nixpkgs.nixlore.dev>
In-Reply-To: <606801@nixpkgs.nixlore.dev>
References: <606801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606801/commits/0de9cf4138e13f5658c854b9784cbe61fc543db6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gs/gsoap/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gs/gsoap/package.nix b/pkgs/by-name/gs/gsoap/package.nix
index 97e03b787d5d..6e9b08bb19a8 100644
--- a/pkgs/by-name/gs/gsoap/package.nix
+++ b/pkgs/by-name/gs/gsoap/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gsoap";
   version = "2.8.149";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://sourceforge/gsoap2/gsoap_${finalAttrs.version}.zip";
     hash = "sha256-cu19mNC2Go5kcFEVy+TaJtGi1TWMxlto99nKQPuIvw8=";

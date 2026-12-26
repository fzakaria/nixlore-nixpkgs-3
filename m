From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nss: use tag
Date: Sat, 26 Dec 2026 22:13:35 +0000
Message-ID: <607792.patch.2ef0cd6a4392@nixpkgs.nixlore.dev>
In-Reply-To: <607792@nixpkgs.nixlore.dev>
References: <607792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607792/commits/2ef0cd6a439298c647488efec85f64e63ef0f643
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index 1f91f4f38682..9d44a63aaf8c 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (
     src = fetchFromGitHub {
       owner = "mozilla";
       repo = "nss";
-      rev = "NSS_${underscoreVersion}_RTM";
+      tag = "NSS_${underscoreVersion}_RTM";
       inherit hash;
     };
 

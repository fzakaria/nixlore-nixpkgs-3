From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nfs-utils: enable structuredAttrs
Date: Fri, 25 Dec 2026 19:25:17 +0000
Message-ID: <607350.patch.6b0a80819697@nixpkgs.nixlore.dev>
In-Reply-To: <607350@nixpkgs.nixlore.dev>
References: <607350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607350/commits/6b0a80819697cd4d36b652b2b15d9180d469c679
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index f76d1d85a308..0db1eedb8a23 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -202,6 +202,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Linux user-space NFS utilities";
 

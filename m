From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmrss: set __structuredAttrs, strictDeps
Date: Mon, 14 Dec 2026 23:06:34 +0000
Message-ID: <602545.patch.33566ee147cb@nixpkgs.nixlore.dev>
In-Reply-To: <602545@nixpkgs.nixlore.dev>
References: <602545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602545/commits/33566ee147cb7d8950eae24ca801f5812c908303
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmrss/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libmrss/package.nix b/pkgs/by-name/li/libmrss/package.nix
index 3cfe79a83f02..a3f928f1ad11 100644
--- a/pkgs/by-name/li/libmrss/package.nix
+++ b/pkgs/by-name/li/libmrss/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libmrss";
   version = "0.19.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "bakulf";
     repo = "libmrss";

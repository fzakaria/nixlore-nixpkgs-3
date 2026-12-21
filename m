From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libmatheval: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:25:14 +0000
Message-ID: <605533.patch.8afd951a15b2@nixpkgs.nixlore.dev>
In-Reply-To: <605533@nixpkgs.nixlore.dev>
References: <605533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605533/commits/8afd951a15b29da571da8703f52fa28a5505a94d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libmatheval/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmatheval/package.nix b/pkgs/by-name/li/libmatheval/package.nix
index f19d90b7e19b..75ad50f4a651 100644
--- a/pkgs/by-name/li/libmatheval/package.nix
+++ b/pkgs/by-name/li/libmatheval/package.nix
@@ -12,11 +12,18 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.1.11";
   pname = "libmatheval";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     flex
+    guile # For the guile and guile-config programs
+  ];
+  buildInputs = [
+    flex # For libfl
+    guile
   ];
-  buildInputs = [ guile ];
 
   src = fetchurl {
     url = "https://ftp.gnu.org/gnu/libmatheval/libmatheval-${finalAttrs.version}.tar.gz";

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] powertop: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:22:05 +0000
Message-ID: <605532.patch.60ce8abfc954@nixpkgs.nixlore.dev>
In-Reply-To: <605532@nixpkgs.nixlore.dev>
References: <605532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605532/commits/60ce8abfc95411ff069f27209fd34f3e726814ff
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/po/powertop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/po/powertop/package.nix b/pkgs/by-name/po/powertop/package.nix
index 845aced08ab7..e17cca7f6b9a 100644
--- a/pkgs/by-name/po/powertop/package.nix
+++ b/pkgs/by-name/po/powertop/package.nix
@@ -35,10 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
+    gettext # msgfmt
   ];
 
   buildInputs = [

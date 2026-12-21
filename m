From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] clapgrep: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:00:27 +0000
Message-ID: <605555.patch.c95a0e749c39@nixpkgs.nixlore.dev>
In-Reply-To: <605555@nixpkgs.nixlore.dev>
References: <605555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605555/commits/c95a0e749c396a643e21ada2f5402a4d4f9366a0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/clapgrep/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/clapgrep/package.nix b/pkgs/by-name/cl/clapgrep/package.nix
index 069d768dc342..523f0c32fa6b 100644
--- a/pkgs/by-name/cl/clapgrep/package.nix
+++ b/pkgs/by-name/cl/clapgrep/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lkQ78BR1wj+R0rFMQ8q5B12ZOHNEbniYieFZ+1M9au0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja

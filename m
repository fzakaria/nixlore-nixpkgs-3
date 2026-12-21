From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] moospace: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:24:17 +0000
Message-ID: <605491.patch.64af96ab699c@nixpkgs.nixlore.dev>
In-Reply-To: <605491@nixpkgs.nixlore.dev>
References: <605491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605491/commits/64af96ab699cdcfe5e41c7e6442147febd4f9e85
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/mo/moospace/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moospace/package.nix b/pkgs/by-name/mo/moospace/package.nix
index b32da0adfd16..8d05a422fd0d 100644
--- a/pkgs/by-name/mo/moospace/package.nix
+++ b/pkgs/by-name/mo/moospace/package.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation {
     sha256 = "10vsbddf6d7i06040850v8xkmqh3bqawczs29kfgakair809wqxl";
   };
 
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     faust2jaqt
     faust2lv2
   ];

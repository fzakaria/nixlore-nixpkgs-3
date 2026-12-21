From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] libgnomekbd: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:08:33 +0000
Message-ID: <605482.patch.6f8b2b2d7677@nixpkgs.nixlore.dev>
In-Reply-To: <605482@nixpkgs.nixlore.dev>
References: <605482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605482/commits/6f8b2b2d76770b701fef5d3b75dba42462b938b4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libgnomekbd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libgnomekbd/package.nix b/pkgs/by-name/li/libgnomekbd/package.nix
index 8d495cfe59c7..17b136456efc 100644
--- a/pkgs/by-name/li/libgnomekbd/package.nix
+++ b/pkgs/by-name/li/libgnomekbd/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation rec {
     sha256 = "ItxZVm1zwAZTUPWpc0DmLsx7CMTfGRg4BLuL4kyP6HA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja

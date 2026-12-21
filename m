From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] networkmanagerapplet: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:49:18 +0000
Message-ID: <605510.patch.3e7e99bc72bf@nixpkgs.nixlore.dev>
In-Reply-To: <605510@nixpkgs.nixlore.dev>
References: <605510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605510/commits/3e7e99bc72bf888228b32acf45313c36f6b4b061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ne/networkmanagerapplet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanagerapplet/package.nix b/pkgs/by-name/ne/networkmanagerapplet/package.nix
index 5651428171bc..58adb9f15d78 100644
--- a/pkgs/by-name/ne/networkmanagerapplet/package.nix
+++ b/pkgs/by-name/ne/networkmanagerapplet/package.nix
@@ -60,6 +60,9 @@ stdenv.mkDerivation rec {
     adwaita-icon-theme
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja

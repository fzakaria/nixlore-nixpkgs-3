From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lxqt.liblxqt: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:02:17 +0000
Message-ID: <605476.patch.2170a1724c9a@nixpkgs.nixlore.dev>
In-Reply-To: <605476@nixpkgs.nixlore.dev>
References: <605476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605476/commits/2170a1724c9a95bb9dbe81fcbef1b9f7acf49418
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/desktops/lxqt/liblxqt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/lxqt/liblxqt/default.nix b/pkgs/desktops/lxqt/liblxqt/default.nix
index 16e31380d797..70e9685af4c9 100644
--- a/pkgs/desktops/lxqt/liblxqt/default.nix
+++ b/pkgs/desktops/lxqt/liblxqt/default.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-+ItOg28aavjXdv2QFreZbhKoPUJH6s32ixBB83YeCPM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     lxqt-build-tools

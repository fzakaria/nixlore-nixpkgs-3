From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] pinit: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:52:33 +0000
Message-ID: <605511.patch.b22030a47711@nixpkgs.nixlore.dev>
In-Reply-To: <605511@nixpkgs.nixlore.dev>
References: <605511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605511/commits/b22030a47711acd5a93b73ab3e424a362244a903
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pi/pinit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pi/pinit/package.nix b/pkgs/by-name/pi/pinit/package.nix
index c0296b5239d7..e9dedd6ce86b 100644
--- a/pkgs/by-name/pi/pinit/package.nix
+++ b/pkgs/by-name/pi/pinit/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v/GFgEStQPQxwnPiTCa8gSDj8jZqJkUqLRV/WfBx3Tc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja

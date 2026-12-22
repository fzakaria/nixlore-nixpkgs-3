From: "Anirudh-K96" <anirudh.kosgi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitchord: set strictDeps and structuredAttrs
Date: Tue, 22 Dec 2026 18:23:34 +0000
Message-ID: <606053.patch.f836dfa3f931@nixpkgs.nixlore.dev>
In-Reply-To: <606053@nixpkgs.nixlore.dev>
References: <606053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606053/commits/f836dfa3f931c872df8295810e81159dbcbabce1
X-GitHub-Login: Anirudh-K96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (DeepSeek V4.1 Flash)

Assisted-by: Claude (Claude Sonnet 5.6)
---
 pkgs/by-name/bi/bitchord/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bi/bitchord/package.nix b/pkgs/by-name/bi/bitchord/package.nix
index 149ad7f96252..6f8471deb0fe 100644
--- a/pkgs/by-name/bi/bitchord/package.nix
+++ b/pkgs/by-name/bi/bitchord/package.nix
@@ -13,6 +13,9 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
   pname = "bitchord";
   version = "1.12";
 

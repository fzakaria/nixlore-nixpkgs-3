From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] masscan: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:18:50 +0000
Message-ID: <605529.patch.e98d78d1bc53@nixpkgs.nixlore.dev>
In-Reply-To: <605529@nixpkgs.nixlore.dev>
References: <605529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605529/commits/e98d78d1bc537c966b96cd291348567d0fe6f934
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/masscan/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/masscan/package.nix b/pkgs/by-name/ma/masscan/package.nix
index c9eadc25de5a..04600242d153 100644
--- a/pkgs/by-name/ma/masscan/package.nix
+++ b/pkgs/by-name/ma/masscan/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile --replace "-pm755" "-pDm755"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles

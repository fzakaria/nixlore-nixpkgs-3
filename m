From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneanime: enable structuredAttrs for libopencc
Date: Tue, 22 Dec 2026 12:12:45 +0000
Message-ID: <605964.patch.ce6d42bb4fd1@nixpkgs.nixlore.dev>
In-Reply-To: <605964@nixpkgs.nixlore.dev>
References: <605964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605964/commits/ce6d42bb4fd1a7e5b34fcbcb030b098d913a1037
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneanime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index 80d8313e9aec..d96896c84874 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -50,6 +50,8 @@ let
       runHook postInstall
     '';
 
+    __structuredAttrs = true;
+
     meta = {
       homepage = "https://github.com/Predidit/open_chinese_convert_bridge";
       license = lib.licenses.gpl3Plus;

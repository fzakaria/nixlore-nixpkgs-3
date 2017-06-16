From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] rewritefs: add remark to patch
Date: Fri, 16 Jun 2017 11:56:58 +0000
Message-ID: <26628.patch.878381fd4d61@nixpkgs.nixlore.dev>
In-Reply-To: <26628@nixpkgs.nixlore.dev>
References: <26628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26628/commits/878381fd4d61433ba6c880983cd127e9641d38c2
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rewritefs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/rewritefs/default.nix b/pkgs/os-specific/linux/rewritefs/default.nix
index ac796c1fe589..8ec46d64600a 100644
--- a/pkgs/os-specific/linux/rewritefs/default.nix
+++ b/pkgs/os-specific/linux/rewritefs/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ pkgconfig fuse pcre ];
 
   prePatch = ''
+    # do not set sticky bit in nix store
     substituteInPlace Makefile --replace 6755 0755
   '';
 

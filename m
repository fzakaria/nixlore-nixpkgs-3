From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] verasco: mark as broken
Date: Fri, 24 Aug 2018 10:09:35 +0000
Message-ID: <45566.patch.883b896c2963@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566/commits/883b896c2963f3a4d59a31b406d1ffd88cc087b5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/verasco/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/analysis/verasco/default.nix b/pkgs/development/tools/analysis/verasco/default.nix
index 7f623e72dc31..448a9f480ec6 100644
--- a/pkgs/development/tools/analysis/verasco/default.nix
+++ b/pkgs/development/tools/analysis/verasco/default.nix
@@ -47,5 +47,6 @@ stdenv.mkDerivation rec {
     maintainers = with stdenv.lib.maintainers; [ vbgl ];
     license = stdenv.lib.licenses.unfree;
     platforms = with stdenv.lib.platforms; darwin ++ linux;
+    broken = true; # 2018-08-24
   };
 }

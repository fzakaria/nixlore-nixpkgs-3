From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] top-level: Remove redundant parentheses
Date: Wed, 02 Nov 2016 21:44:56 +0000
Message-ID: <20108.patch.05977b236b2a@nixpkgs.nixlore.dev>
In-Reply-To: <20108@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108/commits/05977b236b2a925983224c24d6e14aed796e7a14
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 7d370bec6b5d..012db1e393b4 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -77,9 +77,9 @@ let
     };
 
   trivialBuilders = self: super:
-    (import ../build-support/trivial-builders.nix {
+    import ../build-support/trivial-builders.nix {
       inherit lib; inherit (self) stdenv stdenvNoCC; inherit (self.xorg) lndir;
-    });
+    };
 
   stdenvDefault = self: super: (import ./stdenv.nix topLevelArguments) pkgs;
 

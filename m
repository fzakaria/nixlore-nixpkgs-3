From: "Vasiliy Solovey" <miltador@yandex.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] clion1: remove package It is no longer present on JetBrains download servers and is very outdated.
Date: Sat, 01 Apr 2017 09:11:43 +0000
Message-ID: <24526.patch.d41dee0a9f3f@nixpkgs.nixlore.dev>
In-Reply-To: <24526@nixpkgs.nixlore.dev>
References: <24526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24526/commits/d41dee0a9f3f85eec872171565ebb81e1f4b6bb2
X-GitHub-Login: miltador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index de96e8d6e39d..6080a9ab8431 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -146,18 +146,6 @@ in
     wmClass = "jetbrains-clion";
   };
 
-  clion1 = buildClion rec {
-    name = "clion-${version}";
-    version = "1.2.5";
-    description  = "C/C++ IDE. New. Intelligent. Cross-platform";
-    license = stdenv.lib.licenses.unfree;
-    src = fetchurl {
-      url = "https://download.jetbrains.com/cpp/${name}.tar.gz";
-      sha256 = "0ll1rcnnbd1if6x5rp3qw35lvp5zdzmvyg9n1lha89i34xiw36jp";
-    };
-    wmClass = "jetbrains-clion";
-  };
-
   idea14-community = buildIdea rec {
     name = "idea-community-${version}";
     version = "14.1.7";

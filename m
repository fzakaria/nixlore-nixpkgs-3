From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.keyfreq: init at 1.8
Date: Tue, 10 May 2016 18:35:12 +0000
Message-ID: <15368.patch.0a67a1ca908e@nixpkgs.nixlore.dev>
In-Reply-To: <15368@nixpkgs.nixlore.dev>
References: <15368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15368/commits/0a67a1ca908edaa70ef0939aed9d9dd62d293cd1
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dacap/keyfreq
---
 pkgs/top-level/emacs-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 426a2a4185b7..a759ccae77a2 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -1072,6 +1072,17 @@ let
     };
   };
 
+  keyfreq = trivialBuild rec {
+    pname = "keyfreq";
+    version = "1.8";
+    src = fetchFromGitHub {
+      owner = "dacap";
+      repo = "keyfreq";
+      rev = "1.8";
+      sha256 = "0ways4ksb9pk2kkpgclsxgc0ycfwcr8vghlbv5ic4y0c4ycmlb2d";
+    };
+  };
+
   lcs = melpaBuild rec {
     pname   = "lcs";
     version = circe.version;

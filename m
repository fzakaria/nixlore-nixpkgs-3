From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] emacs-alert: 1.2 -> 1.2
Date: Sat, 24 Sep 2016 00:35:33 +0000
Message-ID: <18907.patch.7356f26fdc86@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/7356f26fdc86b654f03d83ff48dd9477b9563032
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 7711523bc62c..a06031cd7a74 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,22 +151,6 @@ let
     };
   };
 
-  alert = melpaBuild rec {
-    pname = "alert";
-    version = "1.2";
-    src = fetchFromGitHub {
-      owner = "jwiegley";
-      repo  = pname;
-      rev   = "v${version}";
-      sha256 = "1vpc3q40m6dcrslki4bg725j4kv6c6xfxwjjl1ilg7la49fwwf26";
-    };
-    packageRequires = [ gntp log4e ];
-    meta = {
-      description = "A Growl-like alerts notifier for Emacs";
-      license = gpl2Plus;
-    };
-  };
-
   anzu = melpaBuild rec {
     pname = "anzu";
     version = "0.52";

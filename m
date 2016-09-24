From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] emacs-exec-path-from-shell: 20141022 -> 1.11
Date: Sat, 24 Sep 2016 00:35:57 +0000
Message-ID: <18907.patch.94463e3d7781@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/94463e3d7781837e726aaa1af4bfc1cd75200a1b
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index dfe0f14c2fa9..85dd6a2db7af 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -229,21 +229,6 @@ let
     };
   };
 
-  exec-path-from-shell = melpaBuild rec {
-    pname   = "exec-path-from-shell";
-    version = "20141022";
-    src = fetchFromGitHub {
-      owner  = "purcell";
-      repo   = pname;
-      rev    = "e4af0e9b44738e7474c89ed895200b42e6541515";
-      sha256 = "0lxikiqf1jik88lf889q4f4f8kdgg3npciz298x605nhbfd5snbd";
-    };
-    meta = {
-      description = "Slurp environment variables from shell to Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   expand-region = melpaBuild rec {
     pname   = "expand-region";
     version = "20150902";

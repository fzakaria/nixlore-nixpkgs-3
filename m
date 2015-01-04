From: "dev.hell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] all-packages: Add libnotify option to profanity
Date: Sun, 04 Jan 2015 21:41:54 +0000
Message-ID: <5582.patch.bd039dd6674b@nixpkgs.nixlore.dev>
In-Reply-To: <5582@nixpkgs.nixlore.dev>
References: <5582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5582/commits/bd039dd6674b520a983bf534464ff80dedeb2f28
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the option to build profanity with libnotify.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80abefbc1020..5da42fa5338e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10579,7 +10579,9 @@ let
   # And I don't want to rewrite all rules
   procmail = callPackage ../applications/misc/procmail { };
 
-  profanity = callPackage ../applications/networking/instant-messengers/profanity { };
+  profanity = callPackage ../applications/networking/instant-messengers/profanity {
+    libnotifySupport = config.profanity.libnotifySupport or true;
+  };
 
   pstree = callPackage ../applications/misc/pstree { };
 

From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix auto-complete
Date: Mon, 09 Feb 2015 00:40:07 +0000
Message-ID: <6250.patch.04509a3c3656@nixpkgs.nixlore.dev>
In-Reply-To: <6250@nixpkgs.nixlore.dev>
References: <6250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6250/commits/04509a3c3656e5f99f13b1f6d8ff57be6c7655f5
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-24/packages/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-24/packages/default.nix b/pkgs/applications/editors/emacs-24/packages/default.nix
index e97250690cfe..249fa7393562 100644
--- a/pkgs/applications/editors/emacs-24/packages/default.nix
+++ b/pkgs/applications/editors/emacs-24/packages/default.nix
@@ -68,9 +68,10 @@ rec {
   });
   
   auto-complete = melpa.mkDerivation (self: {
-    pname = "auto-complete-1.3.1";
+    pname = "auto-complete";
+    version = "1.3.1";
     src = fetchurl {
-      url = "http://cx4a.org/pub/auto-complete/${self.pname}.tar.bz2";
+      url = "http://cx4a.org/pub/auto-complete/${self.fname}.tar.bz2";
       sha256 = "124qxfp0pcphwlmrasbfrci48brxnrzc38h4wcf2sn20x1mvcrlj";
     };
     meta = {

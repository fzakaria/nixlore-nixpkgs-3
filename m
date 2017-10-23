From: =?utf-8?q?Maxime_D=C3=A9n=C3=A8s?= <mail@maximedenes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.QuickChick: remove support for coq 8.7
Date: Mon, 23 Oct 2017 07:07:38 +0000
Message-ID: <30708.patch.41df85dd1ba5@nixpkgs.nixlore.dev>
In-Reply-To: <30708@nixpkgs.nixlore.dev>
References: <30708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30708/commits/41df85dd1ba51abe225670ce39b2c7b30fb75da3
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coqPackages_8_7.QuickChick won't build since Coq 8.7.0 is not yet supported
upstream.
---
 pkgs/development/coq-modules/QuickChick/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/coq-modules/QuickChick/default.nix b/pkgs/development/coq-modules/QuickChick/default.nix
index 688182f4e5eb..af509dee29c4 100644
--- a/pkgs/development/coq-modules/QuickChick/default.nix
+++ b/pkgs/development/coq-modules/QuickChick/default.nix
@@ -20,11 +20,6 @@ let param =
       sha256 = "06kwnrfndnr6w8bmaa2s0i0rkqyv081zj55z3vcyn0wr6x6mlsz9";
     };
 
-    "8.7" = {
-      version = "20170616";
-      rev = "366ee3f8e599b5cab438a63a09713f44ac544c5a";
-      sha256 = "06kwnrfndnr6w8bmaa2s0i0rkqyv081zj55z3vcyn0wr6x6mlsz9";
-    };
   }."${coq.coq-version}"
 ; in
 

From: "Rahul Gopinath" <gopinath@eecs.oregonstate.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvish: disable darwin
Date: Wed, 29 Jun 2016 04:15:51 +0000
Message-ID: <16589.patch.8c7a32a670c8@nixpkgs.nixlore.dev>
In-Reply-To: <16589@nixpkgs.nixlore.dev>
References: <16589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16589/commits/8c7a32a670c8985672a901bc6dae43d065d842cb
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/elvish/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index e793814bb240..021d4f074edd 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -20,5 +20,6 @@ buildGoPackage rec {
     homepage = https://github.com/elves/elvish;
     license = licenses.bsd2;
     maintainers = with maintainers; [ vrthra ];
+    platforms = with platforms; [ linux ];
   };
 }

From: "Havvy" <ryan.havvy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Mark mdbook as broken on Darwin
Date: Tue, 20 Feb 2018 22:47:20 +0000
Message-ID: <35250.patch.0af73ad3872e@nixpkgs.nixlore.dev>
In-Reply-To: <35250@nixpkgs.nixlore.dev>
References: <35250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35250/commits/0af73ad3872e088c1a523bb07bf9552c30fcb518
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index d94be8b53e6e..5bbe8cfd0943 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -22,5 +22,9 @@ rustPlatform.buildRustPackage rec {
     license = [ licenses.asl20 licenses.mit ];
     maintainers = [ maintainers.havvy ];
     platforms = platforms.all;
+
+    # Because CoreServices needs to be updated,
+    # but Apple won't release the source.
+    broken = stdenv.isDarwin;
   };
 }

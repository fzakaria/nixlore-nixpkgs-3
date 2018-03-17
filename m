From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/44] Revert "[cctools] check if stdenv isDarwin, not if targetPlatform isDarwin"
Date: Sat, 17 Mar 2018 15:41:51 +0000
Message-ID: <37254.patch.7fd694acdd8a@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/7fd694acdd8a2cbec2f92a2280e4dd887c1b2067
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4b6c9232b6e6b8fcfc27bf601bbeb9e3aea91818.
---
 pkgs/os-specific/darwin/cctools/port.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
index 6c2c24e9311c..4637a74187cf 100644
--- a/pkgs/os-specific/darwin/cctools/port.nix
+++ b/pkgs/os-specific/darwin/cctools/port.nix
@@ -21,7 +21,7 @@ let
     "${targetPlatform.config}-";
 in
 
-assert stdenv.isDarwin;
+assert targetPlatform.isDarwin;
 
 # Non-Darwin alternatives
 assert (!hostPlatform.isDarwin) -> (maloader != null && xctoolchain != null);

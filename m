From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] amdapp-sdk: fix x86 arch typo
Date: Fri, 05 Apr 2013 18:24:37 +0000
Message-ID: <450.patch.af560815da77@nixpkgs.nixlore.dev>
In-Reply-To: <450@nixpkgs.nixlore.dev>
References: <450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450/commits/af560815da77d64f0037a5f005eaf3ea1dfc5af0
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/amdapp-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/amdapp-sdk/default.nix b/pkgs/development/misc/amdapp-sdk/default.nix
index 34140a900462..f47a8983f017 100644
--- a/pkgs/development/misc/amdapp-sdk/default.nix
+++ b/pkgs/development/misc/amdapp-sdk/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
          else "32";
 
   arch = if stdenv.system == "x86_64-linux" then "x86_64"
-         else "i686";
+         else "x86";
 
   # TODO: Add optional aparapi support
   patches = [ ./01-remove-aparapi-samples.patch ];

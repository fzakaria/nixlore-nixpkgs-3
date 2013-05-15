From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix empty cleanupCmds in myEnvFun.
Date: Wed, 15 May 2013 14:34:51 +0000
Message-ID: <536.patch.2d28862ff363@nixpkgs.nixlore.dev>
In-Reply-To: <536@nixpkgs.nixlore.dev>
References: <536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536/commits/2d28862ff3638b424a9f1db772c73141c96ec993
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

foo() { } error's in bash. This patch adds a single 'true' to the
function to make sure it's always valid & succeeds.

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/misc/my-env/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index e89a8ebb230d..e27758e163a5 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -136,6 +136,7 @@ mkDerivation {
 
       nix_cleanup() {
         ${cleanupCmds}
+        true
       }
 
       export PATH

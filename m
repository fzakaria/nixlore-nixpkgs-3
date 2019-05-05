From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Prefer meaningful lib functions for string manipualtion
Date: Sun, 05 May 2019 16:52:58 +0000
Message-ID: <60996.patch.887163eeb8b4@nixpkgs.nixlore.dev>
In-Reply-To: <60996@nixpkgs.nixlore.dev>
References: <60996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60996/commits/887163eeb8b4b8c57194f623ad3c55cb05803817
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: layus <layus.on@gmail.com>
---
 lib/types.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index de45bbe0deb8..a4d81d0ea4fa 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -241,8 +241,8 @@ rec {
 
     shell = either path shellPackage // {
       check = x: (path.check x || shellPackage.check) &&
-        builtins.substring 0 8 (toString x) != "/var/run" || throw ''
-          /var/run is deprecated. Please use ${builtins.substring 4 100 (toString x)} instead of ${x} for your shell.
+        hasPrefix "/var/run/" (toString x) || throw ''
+          /var/run is deprecated. Please use ${removePrefix "/var" (toString x)} instead of ${x} for your shell.
         '';
     };
 

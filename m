From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib: add fileContents function
Date: Fri, 29 Jul 2016 08:30:31 +0000
Message-ID: <17357.patch.56575cc0ac28@nixpkgs.nixlore.dev>
In-Reply-To: <17357@nixpkgs.nixlore.dev>
References: <17357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17357/commits/56575cc0ac289d1f50358297cb72d9cd73f24630
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index 5e5f7b378667..daf845839343 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -479,4 +479,14 @@ rec {
       absolutePaths = builtins.map (path: builtins.toPath (root + "/" + path)) relativePaths;
     in
       absolutePaths;
+
+  /* Read the contents of a file removing the trailing \n
+
+     Example:
+       $ echo "1.0" > ./version
+
+       fileContents ./version
+       => "1.0"
+  */
+  fileContents = file: removeSuffix "\n" (builtins.readFile file);
 }

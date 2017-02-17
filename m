From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Add a function to filter sources by regular expressions.
Date: Fri, 17 Feb 2017 19:00:17 +0000
Message-ID: <22912.patch.cb96ed615e48@nixpkgs.nixlore.dev>
In-Reply-To: <22912@nixpkgs.nixlore.dev>
References: <22912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22912/commits/cb96ed615e48d13c165046363623f0f0e7007796
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index f41abe1e1eae..8f312a9db5c4 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -26,6 +26,12 @@ rec {
 
   cleanSource = builtins.filterSource cleanSourceFilter;
 
+  # Filter sources by a list of regular expressions.
+  #
+  # E.g. `src = sourceByRegex ./my-subproject [".*\.py$" "^database.sql$"]`
+  sourceByRegex = src: regexes: builtins.filterSource (path: type:
+    let relPath = lib.removePrefix (toString src + "/") (toString path);
+    in lib.any (re: builtins.match re relPath != null) regexes) src;
 
   # Get all files ending with the specified suffices from the given
   # directory or its descendants.  E.g. `sourceFilesBySuffices ./dir

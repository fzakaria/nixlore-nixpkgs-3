From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-plugins: Add --sync flag to update.py.
Date: Fri, 20 Mar 2020 16:54:49 +0000
Message-ID: <83008.patch.655cf6212764@nixpkgs.nixlore.dev>
In-Reply-To: <83008@nixpkgs.nixlore.dev>
References: <83008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83008/commits/655cf621276438164977293dba742b51413f841b
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/update.py | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
index 0ef93ac569ab..647a9b4ce224 100755
--- a/pkgs/misc/vim-plugins/update.py
+++ b/pkgs/misc/vim-plugins/update.py
@@ -407,6 +407,12 @@ def parse_args():
         default=DEFAULT_OUT,
         help="Filename to save generated nix code",
     )
+    parser.add_argument(
+        "--sync",
+        dest="sync",
+        action="store_true",
+        help="Fetch plugins synchronously. This can be useful for debugging."
+    )
 
     return parser.parse_args()
 
@@ -421,10 +427,11 @@ def main() -> None:
     prefetch_with_cache = functools.partial(prefetch, cache=cache)
 
     try:
-        # synchronous variant for debugging
-        # results = list(map(prefetch_with_cache, plugin_names))
-        pool = Pool(processes=30)
-        results = pool.map(prefetch_with_cache, plugin_names)
+        if args.sync:
+            results = list(map(prefetch_with_cache, plugin_names))
+        else:
+            pool = Pool(processes=30)
+            results = pool.map(prefetch_with_cache, plugin_names)
     finally:
         cache.store()
 

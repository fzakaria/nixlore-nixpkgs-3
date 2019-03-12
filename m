From: "Ethan Glasser-Camp" <ethan@betacantrips.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualenv: Update patch for 16.2.0
Date: Tue, 12 Mar 2019 19:30:52 +0000
Message-ID: <57533.patch.767f738abc11@nixpkgs.nixlore.dev>
In-Reply-To: <57533@nixpkgs.nixlore.dev>
References: <57533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57533/commits/767f738abc11b8b35ede5415bdfde0452efcdb5c
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/virtualenv/virtualenv-change-prefix.patch    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/virtualenv/virtualenv-change-prefix.patch b/pkgs/development/python-modules/virtualenv/virtualenv-change-prefix.patch
index 934426bf6ca2..4378e00bb1fc 100644
--- a/pkgs/development/python-modules/virtualenv/virtualenv-change-prefix.patch
+++ b/pkgs/development/python-modules/virtualenv/virtualenv-change-prefix.patch
@@ -52,7 +52,7 @@ index bcf3225..3530997 100755
      site_filename_dst = change_prefix(site_filename, home_dir)
      site_dir = os.path.dirname(site_filename_dst)
      writefile(site_filename_dst, SITE_PY)
-+    wrapper_path = join(prefix, "lib", py_version, "site-packages")
++    wrapper_path = join(prefix, "lib", PY_VERSION, "site-packages")
 +    writefile(
 +        join(site_dir, 'sitecustomize.py',),
 +        "import sys; sys.path.append('%s')" % wrapper_path

From: "Gytis Ivaskevicius" <gytis02.21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix: ulauncher paths finding
Date: Thu, 16 Apr 2020 03:00:10 +0000
Message-ID: <85350.patch.859366dbbde3@nixpkgs.nixlore.dev>
In-Reply-To: <85350@nixpkgs.nixlore.dev>
References: <85350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85350/commits/859366dbbde3672264c63230ad60a5b20afa8744
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix path finding
---
 .../0001-Adjust-get_data_path-for-NixOS.patch | 28 ++++++-------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch b/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch
index f14d7f718027..7a08b386beb5 100644
--- a/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch
+++ b/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch
@@ -16,7 +16,7 @@ diff --git a/ulauncher/config.py b/ulauncher/config.py
 index f21014e..cc636e1 100644
 --- a/ulauncher/config.py
 +++ b/ulauncher/config.py
-@@ -50,15 +50,24 @@ def get_data_path():
+@@ -50,15 +50,13 @@ def get_data_path():
      is specified at installation time.
      """
  
@@ -29,27 +29,15 @@ index f21014e..cc636e1 100644
 -        raise ProjectPathNotFoundError(abs_data_path)
 -
 -    return abs_data_path
-+    paths = list(
-+        filter(
-+            os.path.exists,
-+            [
-+                os.path.join(dir, "ulauncher")
-+                for dir in xdg_data_dirs
-+                # Get path that isn't in the /nix/store so they don't get hardcoded into configs
-+                if not dir.startswith("/nix/store/")
-+                # Exclude .local/share/ulauncher which isn't what we want
-+                if not dir.startswith(xdg_data_home)
-+            ],
-+        )
-+    )
-+
-+    try:
-+        return paths[0]
-+    except:
-+        raise ProjectPathNotFoundError()
++    for xdir in xdg_data_dirs:
++        xdir = os.path.join(xdir, "ulauncher")
++        if (os.path.exists(xdir) and
++            xdir.startswith("/nix/store/") and
++            not xdir.startswith(xdg_data_home)):
++            return xdir
++    raise ProjectPathNotFoundError()
  
  
  def is_wayland():
 -- 
 2.25.1
-

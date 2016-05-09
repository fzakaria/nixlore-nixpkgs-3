From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] Don't fail to resize root, if there is no partition with the label "root". Like in Vagrant VMs
Date: Mon, 09 May 2016 09:37:02 +0000
Message-ID: <15317.patch.cf1f3d2b3ec5@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/cf1f3d2b3ec586ad685bd8078cc4d3040ed9dc31
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flyingcircus/manage/src/fc-resize-root.py        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/flyingcircus/manage/src/fc-resize-root.py b/nixos/modules/flyingcircus/manage/src/fc-resize-root.py
index f59df28f3032..2db6d9eaf88c 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-resize-root.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-resize-root.py
@@ -69,8 +69,16 @@ class Disk(object):
 
 
 if __name__ == '__main__':
-    partition = subprocess.check_output([
-        'blkid', '-L', 'root'])
+    try:
+        partition = subprocess.check_output([
+            'blkid', '-L', 'root'])
+    except subprocess.CalledProcessError as e:
+        if e.returncode == 2:
+            # Label was not found.
+            # This happends for instance on Vagrant, where it is no problem and
+            # should not be an error.
+            raise SystemExit(0)
+
     # The partition output is '/dev/vda1'. We assume we have a single-digit
     # partition number here.
     disk = partition.strip()[:-1]

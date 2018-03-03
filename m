From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/44] gnome3.updateScript: ignore prerelease versions
Date: Sat, 03 Mar 2018 01:49:25 +0000
Message-ID: <36236.patch.d1092a081167@nixpkgs.nixlore.dev>
In-Reply-To: <36236@nixpkgs.nixlore.dev>
References: <36236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36236/commits/d1092a081167cc4fcc14786c842b24fd2cc7fe7a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/find-latest-version.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/find-latest-version.py b/pkgs/desktops/gnome-3/find-latest-version.py
index 63e40f5acd20..d9155fe23930 100644
--- a/pkgs/desktops/gnome-3/find-latest-version.py
+++ b/pkgs/desktops/gnome-3/find-latest-version.py
@@ -12,8 +12,10 @@ def odd_unstable(version_str, selected):
         return True
 
     even = version[1] % 2 == 0
+    prerelease = version[1] >= 90
+    stable = even and not prerelease
     if selected == 'stable':
-        return even
+        return stable
     else:
         return True
 

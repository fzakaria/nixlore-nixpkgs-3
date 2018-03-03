From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/44] gnome3.updateScript: fix updating to unstable versions
Date: Sat, 03 Mar 2018 01:49:24 +0000
Message-ID: <36236.patch.4e829000634b@nixpkgs.nixlore.dev>
In-Reply-To: <36236@nixpkgs.nixlore.dev>
References: <36236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36236/commits/4e829000634bbb683186af56ba8fe2443a8ba0c1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/find-latest-version.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/find-latest-version.py b/pkgs/desktops/gnome-3/find-latest-version.py
index e6089c69c042..63e40f5acd20 100644
--- a/pkgs/desktops/gnome-3/find-latest-version.py
+++ b/pkgs/desktops/gnome-3/find-latest-version.py
@@ -15,7 +15,7 @@ def odd_unstable(version_str, selected):
     if selected == 'stable':
         return even
     else:
-        return not even
+        return True
 
 def no_policy(version, selected):
     return True

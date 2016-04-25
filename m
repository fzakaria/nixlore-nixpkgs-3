From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] httpretty: make patch conditional on python version
Date: Mon, 25 Apr 2016 16:57:21 +0000
Message-ID: <14983.patch.a3ef1ad66c78@nixpkgs.nixlore.dev>
In-Reply-To: <14983@nixpkgs.nixlore.dev>
References: <14983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14983/commits/a3ef1ad66c7867f78e64eca8352ab20ac53bac23
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89b8bebf9c04..87dab9a52c8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10443,7 +10443,8 @@ in modules // {
       DIFF
 
       # Explicit encoding flag is required with python3, unless locale is set.
-      patch -p0 -i ${../development/python-modules/httpretty/setup.py.patch}
+      ${if !self.isPy3k then "" else
+        "patch -p0 -i ${../development/python-modules/httpretty/setup.py.patch}"}
     '';
 
     meta = {

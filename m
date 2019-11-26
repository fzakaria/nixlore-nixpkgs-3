From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pyglet: fix libGLU path
Date: Tue, 26 Nov 2019 16:23:29 +0000
Message-ID: <74277.patch.08caf8589209@nixpkgs.nixlore.dev>
In-Reply-To: <74277@nixpkgs.nixlore.dev>
References: <74277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74277/commits/08caf85892099135486faa20bde52ab906315c13
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyglet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index b680df21dd74..e6be92c0efb5 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
             if name == 'GL':
                 path = '${libGL}/lib/libGL${ext}'
             elif name == 'GLU':
-                path = '${libGL}/lib/libGLU${ext}'
+                path = '${libGLU}/lib/libGLU${ext}'
             elif name == 'c':
                 path = '${glibc}/lib/libc${ext}.6'
             elif name == 'X11':

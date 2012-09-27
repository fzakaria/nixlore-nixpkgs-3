From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adding pygame.patch
Date: Thu, 27 Sep 2012 12:25:41 +0000
Message-ID: <134.patch.864f0ce00a8a@nixpkgs.nixlore.dev>
In-Reply-To: <134@nixpkgs.nixlore.dev>
References: <134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134/commits/864f0ce00a8abe7ef62197738603ae69fdfdc2d5
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame.patch | 17 +++++++++++++++++
 pkgs/top-level/python-packages.nix           |  4 +++-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pygame.patch

diff --git a/pkgs/development/python-modules/pygame.patch b/pkgs/development/python-modules/pygame.patch
new file mode 100644
index 000000000000..9cd72c049c62
--- /dev/null
+++ b/pkgs/development/python-modules/pygame.patch
@@ -0,0 +1,17 @@
+diff --git a/config_unix.py b/config_unix.py
+index a95c951..0e5c8b3 100644
+--- a/config_unix.py
++++ b/config_unix.py
+@@ -159,10 +159,8 @@ def main():
+     else:
+         incdirs = []
+         libdirs = []
+-    incdirs += ["/usr"+d for d in origincdirs]
+-    libdirs += ["/usr"+d for d in origlibdirs]
+-    incdirs += ["/usr/local"+d for d in origincdirs]
+-    libdirs += ["/usr/local"+d for d in origlibdirs]
++    incdirs += [x[2:] for x in os.environ['NIX_CFLAGS_COMPILE'].split(" ") if x[0:2] == "-I"]
++    libdirs += [x[2:] for x in os.environ['NIX_LDFLAGS'].split(" ") if x[0:2] == "-L"]
+ 
+     for arg in DEPS[0].cflags.split():
+         if arg[:2] == '-I':
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 376cb2b3bbf8..354ff559036c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -790,7 +790,9 @@ let pythonPackages = python.modules // rec {
       url = http://www.pygame.org/ftp/pygame-1.9.1release.tar.gz;
       sha256 = "0cyl0ww4fjlf289pjxa53q4klyn55ajvkgymw0qrdgp4593raq52";
     };
-    patches = [ ./pygame.patch ];
+
+    patches = [ ./development/python-modules/pygame.patch ];
+
     # auto confirming missing dependencies:
     # PORTMIDI and PORTTIME still missing
     patchPhase = ''

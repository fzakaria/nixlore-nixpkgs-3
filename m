From: "Bodil Stokke" <bodil@bodil.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Cleaned up ponysay build, and added maintainer metadata.
Date: Mon, 12 Aug 2013 17:46:17 +0000
Message-ID: <826.patch.b1fc56eb6025@nixpkgs.nixlore.dev>
In-Reply-To: <826@nixpkgs.nixlore.dev>
References: <826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/826/commits/b1fc56eb602548691b1e034f7142e8a18a50d38c
X-GitHub-Login: bodil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/lib/maintainers.nix              |  1 +
 pkgs/tools/misc/ponysay/default.nix   | 17 ++++++++++-------
 pkgs/tools/misc/ponysay/pathfix.patch | 24 ------------------------
 3 files changed, 11 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/tools/misc/ponysay/pathfix.patch

diff --git a/pkgs/lib/maintainers.nix b/pkgs/lib/maintainers.nix
index 354bf39aea53..97bc8b915b80 100644
--- a/pkgs/lib/maintainers.nix
+++ b/pkgs/lib/maintainers.nix
@@ -16,6 +16,7 @@
   bjg = "Brian Gough <bjg@gnu.org>";
   bjornfor = "Bjørn Forsman <bjorn.forsman@gmail.com>";
   bluescreen303 = "Mathijs Kwik <mathijs@bluescreen303.nl>";
+  bodil = "Bodil Stokke <nix@bodil.org>";
   chaoflow = "Florian Friesdorf <flo@chaoflow.net>";
   coconnor = "Corey O'Connor <coreyoconnor@gmail.com>";
   eelco = "Eelco Dolstra <eelco.dolstra@logicblox.com>";
diff --git a/pkgs/tools/misc/ponysay/default.nix b/pkgs/tools/misc/ponysay/default.nix
index 1f281a713011..17be93dda8f7 100644
--- a/pkgs/tools/misc/ponysay/default.nix
+++ b/pkgs/tools/misc/ponysay/default.nix
@@ -10,21 +10,24 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ python3 texinfo makeWrapper ];
 
-  phases = "unpackPhase patchPhase installPhase";
+  inherit python3;
 
-  patches = [ ./pathfix.patch ];
+  phases = "unpackPhase installPhase fixupPhase";
 
   installPhase = ''
-    python3 setup.py --prefix=$out --freedom=partial install --with-shared-cache=$out/share/ponysay
-    for i in $(cd $out/bin && ls); do
-        wrapProgram $out/bin/$i \
-            --prefix PYTHONPATH : "$(toPythonPath $out):$PYTHONPATH"
-    done
+    find -type f -name "*.py" | xargs sed -i "s@/usr/bin/env python3@$python3/bin/python3@g"
+    substituteInPlace setup.py --replace \
+        "fileout.write(('#!/usr/bin/env %s\n' % env).encode('utf-8'))" \
+        "fileout.write(('#!%s/bin/%s\n' % (os.environ['python3'], env)).encode('utf-8'))"
+    python3 setup.py --prefix=$out --freedom=partial install \
+        --with-shared-cache=$out/share/ponysay \
+        --with-bash
   '';
 
   meta = {
     description = "cowsay reimplemention for ponies.";
     homepage = http://terse.tk/ponysay/;
     license = "GPLv3";
+    maintainers = with stdenv.lib.maintainers; [ bodil ];
   };
 }
diff --git a/pkgs/tools/misc/ponysay/pathfix.patch b/pkgs/tools/misc/ponysay/pathfix.patch
deleted file mode 100644
index ad50f6530247..000000000000
--- a/pkgs/tools/misc/ponysay/pathfix.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff -urN ponysay-3.0.1/setup.py ponysay.p/setup.py
---- ponysay-3.0.1/setup.py	2013-04-05 14:28:18.000000000 +0200
-+++ ponysay.p/setup.py	2013-08-10 01:09:30.181043877 +0200
-@@ -514,7 +514,7 @@
-                 for command in commands:
-                     sourceed = 'completion/ponysay.%s' % (command)
-                     generated = 'completion/%s-completion.%s' % (shell, command)
--                    generatorcmd = './completion/auto-auto-complete.py %s --output %s --source %s' % (shell, generated, sourceed)
-+                    generatorcmd = 'python3 completion/auto-auto-complete.py %s --output %s --source %s' % (shell, generated, sourceed)
-                     Popen(generatorcmd.split(' ')).communicate()
-                     if conf[command] is not None:
-                         dest = generated + '.install'
-@@ -559,9 +559,9 @@
-                 for toolcommand in ('--dimensions', '--metadata'):
-                     if not self.free:
-                         print('%s, %s, %s' % ('./src/ponysaytool.py', toolcommand, sharedir))
--                        Popen(['./src/ponysaytool.py', toolcommand, sharedir], stdin=PIPE, stdout=PIPE, stderr=PIPE).communicate()
-+                        Popen(['python3', './src/ponysaytool.py', toolcommand, sharedir], stdin=PIPE, stdout=PIPE, stderr=PIPE).communicate()
-                     else:
--                        params = ['./src/ponysaytool.py', toolcommand, sharedir, '--']
-+                        params = ['python3', './src/ponysaytool.py', toolcommand, sharedir, '--']
-                         for sharefile in os.listdir(sharedir):
-                             if sharefile.endswith('.pony') and (sharefile != '.pony'):
-                                 if not Setup.validateFreedom(sharedir + '/' + sharefile):

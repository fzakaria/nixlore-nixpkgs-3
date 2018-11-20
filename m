From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.manpages.x86_64-linux: fix build
Date: Tue, 20 Nov 2018 15:42:48 +0000
Message-ID: <50843.patch.5e3d57a0905b@nixpkgs.nixlore.dev>
In-Reply-To: <50843@nixpkgs.nixlore.dev>
References: <50843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50843/commits/5e3d57a0905b39124b3071a645169276c36fcca1
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression from #49742. Invalid XML causes the manual to not build, leading
to many broken derivations.
---
 nixos/doc/manual/release-notes/rl-1903.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 9ef5d01c5a95..311c43588773 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -20,8 +20,8 @@
   <itemizedlist>
    <listitem>
     <para>
-    The default Python 3 interpreter is now CPython 3.7 instead of CPython 3.6.
-    <para />
+     The default Python 3 interpreter is now CPython 3.7 instead of CPython 3.6.
+    </para>
    </listitem>
   </itemizedlist>
  </section>

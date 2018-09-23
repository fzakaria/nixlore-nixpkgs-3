From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Make `overrideScope` take arguments in the conventional order
Date: Sun, 23 Sep 2018 18:19:05 +0000
Message-ID: <47239.patch.658a3b903c3e@nixpkgs.nixlore.dev>
In-Reply-To: <47239@nixpkgs.nixlore.dev>
References: <47239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47239/commits/658a3b903c3e8dda897a94a299c94b4c6fccc9c1
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the doc changes for details. Since that implementation did not even
share any code either until I changed it recently in
3cf43547f4be03d1d6eb0bbfc557e2dbc13b4095, this inconsistency is almost
certainly an oversight and not intentional. There's no way to make this
a smooth transition, sadly, but I hope in listing common uses in the
manual, people searching for fixes to their problems will easy find it.
---
 lib/customisation.nix                      |  3 +--
 nixos/doc/manual/release-notes/rl-1809.xml | 22 ++++++++++++++++++++++
 pkgs/build-support/emacs/wrapper.nix       |  2 +-
 3 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0107ed33d9e4..a95622be970b 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -195,10 +195,9 @@ rec {
     let self = f self // {
           newScope = scope: newScope (self // scope);
           callPackage = self.newScope {};
-          # TODO(@Ericson2314): Haromonize argument order of `g` with everything else
           overrideScope = g:
             makeScope newScope
-            (lib.fixedPoints.extends (lib.flip g) f);
+            (lib.fixedPoints.extends g f);
           packages = f;
         };
     in self;
diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
index 92a7223e0412..a4ffbfc81220 100644
--- a/nixos/doc/manual/release-notes/rl-1809.xml
+++ b/nixos/doc/manual/release-notes/rl-1809.xml
@@ -247,6 +247,28 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
       They should be using that anyways for clarity.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     <literal>lib.customization.makeScope</literal> binds a
+     <varname>callPackage</varname> which in turn binds an
+     <varname>overrideScipe</varname>. That <varname>overrideScope</varname>
+     now takes a function with parameters in the opposite order: <literal>self:
+     super: { … }</literal> now whereas it was <literal>super: self: { …
+     }</literal> before. This brings makes it consistent with everything else
+     related to <literal>super: self: { … }</literal> overrides, including
+     even the other more common implementations of
+     <varname>overrideScope</varname> used in the Haskell infrastructure and
+     other language-specific infrastructures. The most prominant uses of
+     <varname>makeScope</varname> today include
+     <varname>emacsPackagesNg</varname>, <varname>q5*</varname>, and most
+     desktop enironments' package sets such as <varname>gnome3</varname>, KDE
+     and <varname>plasma5</varname>, <varname>xfce4-13</varname>, and
+     <varname>deepin</varname>. If you use any of these package sets and
+     experience problems, please check your local configuration for any
+     overrides / overlays and make sure they are now in the conventional
+     <literal>self: super: { … }</literal> form.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index 4e780b104b08..8d1fe3923951 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -21,7 +21,7 @@ set which contains `emacsWithPackages`. For example, to override
 `emacsPackagesNg.emacsWithPackages`,
 ```
 let customEmacsPackages =
-      emacsPackagesNg.overrideScope (super: self: {
+      emacsPackagesNg.overrideScope (self: super: {
         # use a custom version of emacs
         emacs = ...;
         # use the unstable MELPA version of magit

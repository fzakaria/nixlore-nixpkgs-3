From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docs: replace some packageOverrides with overlays
Date: Sun, 15 Jul 2018 08:35:33 +0000
Message-ID: <43560.patch.20c51a2fd7ee@nixpkgs.nixlore.dev>
In-Reply-To: <43560@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560/commits/20c51a2fd7ee6ff33e54ba2462e24eb0175268af
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/multiple-output.xml |   4 +-
 doc/package-notes.xml   | 150 +++++++++++++++++++---------------------
 2 files changed, 75 insertions(+), 79 deletions(-)

diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
index 981b4b966cdf..34fcfce44fa5 100644
--- a/doc/multiple-output.xml
+++ b/doc/multiple-output.xml
@@ -75,8 +75,8 @@
     <note>
      <para>
       At this moment there is no similar configurability for packages installed
-      by <command>nix-env</command>. You can still use approach from
-      <xref linkend="sec-modify-via-packageOverrides" /> to override
+      by <command>nix-env</command>. You can still use overlays
+      (see <xref linkend="chap-overlays" />) to override
       <varname>meta.outputsToInstall</varname> attributes, but that's a rather
       inconvenient way.
      </para>
diff --git a/doc/package-notes.xml b/doc/package-notes.xml
index a6347bfdebaf..f7326d49cc5b 100644
--- a/doc/package-notes.xml
+++ b/doc/package-notes.xml
@@ -233,18 +233,17 @@ $ nix-env -f '&lt;nixpkgs&gt;' -qaP -A eclipses --description
    <varname>jvmArgs</varname> is a list of arguments given to the JVM running
    the Eclipse. For example, say you wish to install the latest Eclipse
    Platform with the popular Eclipse Color Theme plugin and also allow Eclipse
-   to use more RAM. You could then add
+   to use more RAM. You could then add an overlay like
 <screen>
-packageOverrides = pkgs: {
-  myEclipse = with pkgs.eclipses; eclipseWithPlugins {
+self: super: {
+  myEclipse = with self.eclipses; eclipseWithPlugins {
     eclipse = eclipse-platform;
     jvmArgs = [ "-Xmx2048m" ];
     plugins = [ plugins.color-theme ];
   };
 }
 </screen>
-   to your Nixpkgs configuration
-   (<filename>~/.config/nixpkgs/config.nix</filename>) and install it by
+   and install it by
    running <command>nix-env -f '&lt;nixpkgs&gt;' -iA myEclipse</command> and
    afterward run Eclipse as usual. It is possible to find out which plugins are
    available for installation using <varname>eclipseWithPlugins</varname> by
@@ -276,8 +275,8 @@ $ nix-env -f '&lt;nixpkgs&gt;' -qaP -A eclipses.plugins --description
    Expanding the previous example with two plugins using the above functions we
    have
 <screen>
-packageOverrides = pkgs: {
-  myEclipse = with pkgs.eclipses; eclipseWithPlugins {
+self: super: {
+  myEclipse = with self.eclipses; eclipseWithPlugins {
     eclipse = eclipse-platform;
     jvmArgs = [ "-Xmx2048m" ];
     plugins = [
@@ -517,14 +516,13 @@ packageOverrides = pkgs: {
     <literal>company</literal>, <literal>counsel</literal>,
     <literal>flycheck</literal>, <literal>ivy</literal>,
     <literal>magit</literal>, <literal>projectile</literal>, and
-    <literal>use-package</literal> you could use this as a
-    <filename>~/.config/nixpkgs/config.nix</filename> override:
+    <literal>use-package</literal> you could create your own emacs
+    package using an overlay:
    </para>
 
 <screen>
-{
-  packageOverrides = pkgs: with pkgs; {
-    myEmacs = emacsWithPackages (epkgs: (with epkgs.melpaStablePackages; [
+self: super: {
+    myEmacs = self.emacsWithPackages (epkgs: (with epkgs.melpaStablePackages; [
       company
       counsel
       flycheck
@@ -550,71 +548,70 @@ packageOverrides = pkgs: {
    </para>
 
 <screen>
-{
-  packageOverrides = pkgs: with pkgs; rec {
-    myEmacsConfig = writeText "default.el" ''
-;; initialize package
-
-(require 'package)
-(package-initialize 'noactivate)
-(eval-when-compile
-  (require 'use-package))
-
-;; load some packages
-
-(use-package company
-  :bind ("&lt;C-tab&gt;" . company-complete)
-  :diminish company-mode
-  :commands (company-mode global-company-mode)
-  :defer 1
-  :config
-  (global-company-mode))
-
-(use-package counsel
-  :commands (counsel-descbinds)
-  :bind (([remap execute-extended-command] . counsel-M-x)
-         ("C-x C-f" . counsel-find-file)
-         ("C-c g" . counsel-git)
-         ("C-c j" . counsel-git-grep)
-         ("C-c k" . counsel-ag)
-         ("C-x l" . counsel-locate)
-         ("M-y" . counsel-yank-pop)))
-
-(use-package flycheck
-  :defer 2
-  :config (global-flycheck-mode))
-
-(use-package ivy
-  :defer 1
-  :bind (("C-c C-r" . ivy-resume)
-         ("C-x C-b" . ivy-switch-buffer)
-         :map ivy-minibuffer-map
-         ("C-j" . ivy-call))
-  :diminish ivy-mode
-  :commands ivy-mode
-  :config
-  (ivy-mode 1))
-
-(use-package magit
-  :defer
-  :if (executable-find "git")
-  :bind (("C-x g" . magit-status)
-         ("C-x G" . magit-dispatch-popup))
-  :init
-  (setq magit-completing-read-function 'ivy-completing-read))
-
-(use-package projectile
-  :commands projectile-mode
-  :bind-keymap ("C-c p" . projectile-command-map)
-  :defer 5
-  :config
-  (projectile-global-mode))
-    '';
-    myEmacs = emacsWithPackages (epkgs: (with epkgs.melpaStablePackages; [
+self: super: {
+  myEmacsConfig = super.writeText "default.el" ''
+    ;; initialize package
+
+    (require 'package)
+    (package-initialize 'noactivate)
+    (eval-when-compile
+      (require 'use-package))
+
+    ;; load some packages
+
+    (use-package company
+      :bind ("&lt;C-tab&gt;" . company-complete)
+      :diminish company-mode
+      :commands (company-mode global-company-mode)
+      :defer 1
+      :config
+      (global-company-mode))
+
+    (use-package counsel
+      :commands (counsel-descbinds)
+      :bind (([remap execute-extended-command] . counsel-M-x)
+             ("C-x C-f" . counsel-find-file)
+             ("C-c g" . counsel-git)
+             ("C-c j" . counsel-git-grep)
+             ("C-c k" . counsel-ag)
+             ("C-x l" . counsel-locate)
+             ("M-y" . counsel-yank-pop)))
+
+    (use-package flycheck
+      :defer 2
+      :config (global-flycheck-mode))
+
+    (use-package ivy
+      :defer 1
+      :bind (("C-c C-r" . ivy-resume)
+             ("C-x C-b" . ivy-switch-buffer)
+             :map ivy-minibuffer-map
+             ("C-j" . ivy-call))
+      :diminish ivy-mode
+      :commands ivy-mode
+      :config
+      (ivy-mode 1))
+
+    (use-package magit
+      :defer
+      :if (executable-find "git")
+      :bind (("C-x g" . magit-status)
+             ("C-x G" . magit-dispatch-popup))
+      :init
+      (setq magit-completing-read-function 'ivy-completing-read))
+
+    (use-package projectile
+      :commands projectile-mode
+      :bind-keymap ("C-c p" . projectile-command-map)
+      :defer 5
+      :config
+      (projectile-global-mode))
+  '';
+  myEmacs = self.emacsWithPackages (epkgs: (with epkgs.melpaStablePackages; [
       (runCommand "default.el" {} ''
-mkdir -p $out/share/emacs/site-lisp
-cp ${myEmacsConfig} $out/share/emacs/site-lisp/default.el
-'')
+        mkdir -p $out/share/emacs/site-lisp
+        cp ${myEmacsConfig} $out/share/emacs/site-lisp/default.el
+      '')
       company
       counsel
       flycheck
@@ -623,7 +620,6 @@ cp ${myEmacsConfig} $out/share/emacs/site-lisp/default.el
       projectile
       use-package
     ]));
-  };
 }
 </screen>
 

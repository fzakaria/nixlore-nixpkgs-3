From: "James Kay" <james@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciidoctor: add asciidoctor-bibliography extension
Date: Fri, 15 May 2020 10:30:06 +0000
Message-ID: <87882.patch.6a6188fef8df@nixpkgs.nixlore.dev>
In-Reply-To: <87882@nixpkgs.nixlore.dev>
References: <87882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87882/commits/6a6188fef8df2706b9163ce8d427dc2a760663b5
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/asciidoctor/Gemfile    |  1 +
 .../typesetting/asciidoctor/Gemfile.lock      | 20 +++++
 pkgs/tools/typesetting/asciidoctor/gemset.nix | 86 +++++++++++++++++++
 3 files changed, 107 insertions(+)

diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile b/pkgs/tools/typesetting/asciidoctor/Gemfile
index f9329a80a815..eea6135b871b 100644
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile
+++ b/pkgs/tools/typesetting/asciidoctor/Gemfile
@@ -1,5 +1,6 @@
 source 'https://rubygems.org'
 gem 'asciidoctor'
+gem 'asciidoctor-bibliography'
 gem 'asciidoctor-diagram'
 gem 'asciidoctor-pdf'
 gem 'asciidoctor-epub3'
diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock b/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
index 2805d4142f7d..fcb9ce5ca6e5 100644
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
+++ b/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
@@ -6,6 +6,12 @@ GEM
       public_suffix (>= 2.0.2, < 5.0)
     afm (0.2.2)
     asciidoctor (2.0.10)
+    asciidoctor-bibliography (0.3.0)
+      asciidoctor
+      bibtex-ruby
+      citeproc-ruby
+      csl-styles (~> 1)
+      latex-decode (~> 0.2)
     asciidoctor-diagram (2.0.2)
       asciidoctor (>= 1.5.7, < 3.x)
     asciidoctor-epub3 (1.5.0.alpha.16)
@@ -28,8 +34,19 @@ GEM
       thread_safe (~> 0.3.0)
       treetop (~> 1.6.0)
       ttfunk (~> 1.5.0, >= 1.5.1)
+    bibtex-ruby (5.1.4)
+      latex-decode (~> 0.0)
+    citeproc (1.0.10)
+      namae (~> 1.0)
+    citeproc-ruby (1.1.12)
+      citeproc (~> 1.0, >= 1.0.9)
+      csl (~> 1.5)
     coderay (1.1.2)
     concurrent-ruby (1.1.6)
+    csl (1.5.1)
+      namae (~> 1.0)
+    csl-styles (1.0.1.10)
+      csl (~> 1.0)
     css_parser (1.7.1)
       addressable
     gepub (1.0.11)
@@ -38,6 +55,7 @@ GEM
     hashery (2.1.2)
     i18n (1.8.2)
       concurrent-ruby (~> 1.0)
+    latex-decode (0.3.1)
     mathematical (1.6.13)
       ruby-enum (~> 0.4)
     mime-types (3.3.1)
@@ -45,6 +63,7 @@ GEM
     mime-types-data (3.2020.0512)
     mini_portile2 (2.4.0)
     multi_json (1.14.1)
+    namae (1.0.1)
     nokogiri (1.10.9)
       mini_portile2 (~> 2.4.0)
     pdf-core (0.7.0)
@@ -87,6 +106,7 @@ PLATFORMS
 
 DEPENDENCIES
   asciidoctor
+  asciidoctor-bibliography
   asciidoctor-diagram
   asciidoctor-epub3
   asciidoctor-mathematical
diff --git a/pkgs/tools/typesetting/asciidoctor/gemset.nix b/pkgs/tools/typesetting/asciidoctor/gemset.nix
index e2ad4820fab8..655abc49e97e 100644
--- a/pkgs/tools/typesetting/asciidoctor/gemset.nix
+++ b/pkgs/tools/typesetting/asciidoctor/gemset.nix
@@ -40,6 +40,17 @@
     };
     version = "2.0.10";
   };
+  asciidoctor-bibliography = {
+    dependencies = ["asciidoctor" "bibtex-ruby" "citeproc-ruby" "csl-styles" "latex-decode"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1cmwrwl7xrzn4scm9w5s29njws3iyz2dc1l11dq91m2yj8dxyns6";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
   asciidoctor-diagram = {
     dependencies = ["asciidoctor"];
     groups = ["default"];
@@ -84,6 +95,39 @@
     };
     version = "1.5.3";
   };
+  bibtex-ruby = {
+    dependencies = ["latex-decode"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "00zwmmmjrbrxhajdvn1d4rnv2qw00arcj021cwyx3hl6dsv22l2w";
+      type = "gem";
+    };
+    version = "5.1.4";
+  };
+  citeproc = {
+    dependencies = ["namae"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "13vl5sjmksk5a8kjcqnjxh7kn9gn1n4f9p1rvqfgsfhs54p0m6l2";
+      type = "gem";
+    };
+    version = "1.0.10";
+  };
+  citeproc-ruby = {
+    dependencies = ["citeproc" "csl"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1qs6a547vyd1wxbnbkp9g07wl0jiy9xasgp7ahwhlq4cdi9cg6s1";
+      type = "gem";
+    };
+    version = "1.1.12";
+  };
   coderay = {
     groups = ["default"];
     platforms = [];
@@ -104,6 +148,28 @@
     };
     version = "1.1.6";
   };
+  csl = {
+    dependencies = ["namae"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0q8j5b8vhcp64ccv64hyxc9vsy4r640qlvxdz6h9n218wn6w9w3s";
+      type = "gem";
+    };
+    version = "1.5.1";
+  };
+  csl-styles = {
+    dependencies = ["csl"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1z0vr5w3ammzwcb054ydj3dvi30zj12k5rh5ad5p593xjqn1pa7i";
+      type = "gem";
+    };
+    version = "1.0.1.10";
+  };
   css_parser = {
     dependencies = ["addressable"];
     groups = ["default"];
@@ -147,6 +213,16 @@
     };
     version = "1.8.2";
   };
+  latex-decode = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0dqanr69as05vdyp9gx9737w3g44rhyk7x96bh9x01fnf1yalyzd";
+      type = "gem";
+    };
+    version = "0.3.1";
+  };
   mathematical = {
     dependencies = ["ruby-enum"];
     groups = ["default"];
@@ -199,6 +275,16 @@
     };
     version = "1.14.1";
   };
+  namae = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "00w0dgvmdy8lw2b5q9zvhqd5k98a192vdmka96qngi9cvnsh5snw";
+      type = "gem";
+    };
+    version = "1.0.1";
+  };
   nokogiri = {
     dependencies = ["mini_portile2"];
     groups = ["default"];

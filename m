From: "Yurii Rashkovskii" <yrashk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish-foreign-env: suppress additional harmless warnings
Date: Tue, 14 Nov 2017 04:31:45 +0000
Message-ID: <31646.patch.edfdc1d81898@nixpkgs.nixlore.dev>
In-Reply-To: <31646@nixpkgs.nixlore.dev>
References: <31646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31646/commits/edfdc1d81898a39a5be4b91f41b13ebe5e150b78
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per #30645, fish with fish-foreign-env prints this
(harmless) warning:

```
set: Tried to change the read-only variable “_”
```

This patch was developed by @rnhmjoj in the aforementioned
issue discussion
---
 pkgs/shells/fish-foreign-env/default.nix      |  2 +-
 .../fish-foreign-env/hide-path-warnings.patch | 16 -------------
 .../suppress-harmless-warnings.patch          | 23 +++++++++++++++++++
 3 files changed, 24 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/shells/fish-foreign-env/hide-path-warnings.patch
 create mode 100644 pkgs/shells/fish-foreign-env/suppress-harmless-warnings.patch

diff --git a/pkgs/shells/fish-foreign-env/default.nix b/pkgs/shells/fish-foreign-env/default.nix
index 76a979bcda1b..445e961c6499 100644
--- a/pkgs/shells/fish-foreign-env/default.nix
+++ b/pkgs/shells/fish-foreign-env/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
         -i $out/share/fish-foreign-env/functions/*
   '';
 
-  patches = [ ./hide-path-warnings.patch ];
+  patches = [ ./suppress-harmless-warnings.patch ];
 
   meta = with stdenv.lib; {
     description = "A foreign environment interface for Fish shell";
diff --git a/pkgs/shells/fish-foreign-env/hide-path-warnings.patch b/pkgs/shells/fish-foreign-env/hide-path-warnings.patch
deleted file mode 100644
index b7ac4edc5189..000000000000
--- a/pkgs/shells/fish-foreign-env/hide-path-warnings.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/functions/fenv.apply.fish b/functions/fenv.apply.fish
-index 34a25e3..6837e7f 100644
---- a/functions/fenv.apply.fish
-+++ b/functions/fenv.apply.fish
-@@ -30,8 +30,9 @@ function fenv.apply
- 
-         if test "$key" = 'PATH'
-           set value (echo $value | tr ':' '\n')
-+          set -g -x $key $value ^/dev/null
-+        else
-+          set -g -x $key $value
-         end
--
--        set -g -x $key $value
-     end
- end
diff --git a/pkgs/shells/fish-foreign-env/suppress-harmless-warnings.patch b/pkgs/shells/fish-foreign-env/suppress-harmless-warnings.patch
new file mode 100644
index 000000000000..5e4569f0a15c
--- /dev/null
+++ b/pkgs/shells/fish-foreign-env/suppress-harmless-warnings.patch
@@ -0,0 +1,23 @@
+diff --git a/functions/fenv.apply.fish b/functions/fenv.apply.fish
+index 34a25e3..3d94135 100644
+--- a/functions/fenv.apply.fish
++++ b/functions/fenv.apply.fish
+@@ -27,11 +27,17 @@ function fenv.apply
+     for variable in $variables
+         set key (echo $variable | sed 's/=.*//')
+         set value (echo $variable | sed 's/[^=]*=//')
++        set ignore PATH _
+ 
+         if test "$key" = 'PATH'
+           set value (echo $value | tr ':' '\n')
+         end
+ 
+-        set -g -x $key $value
++        if contains $key $ignore
++          set -g -x $key $value ^/dev/null
++        else
++          set -g -x $key $value
++        end
++
+     end
+ end

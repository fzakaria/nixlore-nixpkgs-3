From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: Fix php pcre symbol collissions
Date: Sat, 11 Nov 2017 16:04:47 +0000
Message-ID: <31525.patch.8109fb936a38@nixpkgs.nixlore.dev>
In-Reply-To: <31525@nixpkgs.nixlore.dev>
References: <31525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31525/commits/8109fb936a384ab0857bc8bf62aabb56d396b9de
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix |  2 +-
 .../interpreters/php/fix-pcre.patch           | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/php/fix-pcre.patch

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index b28d5acf9786..da2b71971a7d 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -314,7 +314,7 @@ let
         outputsToInstall = [ "out" "dev" ];
       };
 
-      patches = if !php7 then [ ./fix-paths.patch ] else [ ./fix-paths-php7.patch ];
+      patches = if !php7 then [ ./fix-paths.patch ] else [ ./fix-paths-php7.patch ./fix-pcre.patch ];
 
       postPatch = lib.optional stdenv.isDarwin ''
         substituteInPlace configure --replace "-lstdc++" "-lc++"
diff --git a/pkgs/development/interpreters/php/fix-pcre.patch b/pkgs/development/interpreters/php/fix-pcre.patch
new file mode 100644
index 000000000000..f6430c72261d
--- /dev/null
+++ b/pkgs/development/interpreters/php/fix-pcre.patch
@@ -0,0 +1,33 @@
+--- php-7.1.11/main/php_compat.h	2017-10-25 09:04:42.000000000 +0200
++++ php-7.1.11/main/php_compat2.h	2017-11-11 16:38:08.373273355 +0100
+@@ -28,6 +28,30 @@
+ #endif
+ 
+ #if defined(HAVE_BUNDLED_PCRE) || !defined(PHP_VERSION)
++#define pcre_jit_stack_free       php_pcre_jit_stack_free
++#define pcre_get_compiled_regex_c php_pcre_get_compiled_regex_c
++#define pcre_jit_free_unused_memo php_pcre_jit_free_unused_memo
++#define pcre_get_compiled_regex   php_pcre_get_compiled_regex
++#define pcre_stack_guard          php_pcre_stack_guard
++#define pcre_get_compiled_regex_e php_pcre_get_compiled_regex_e
++#define pcre_globals_id           php_pcre_globals_id
++#define pcre_jit_stack_alloc      php_pcre_jit_stack_alloc
++#define pcre_free_study           php_pcre_free_study
++#define pcre_assign_jit_stack     php_pcre_assign_jit_stack
++#define pcre_clean_cache          php_pcre_clean_cache
++#define pcre_functions            php_pcre_functions
++#define pcre_module_entry         php_pcre_module_entry
++#define pcre_jit_stack_free       php_pcre_jit_stack_free
++#define pcre_get_compiled_regex_c php_pcre_get_compiled_regex_c
++#define pcre_jit_free_unused_memo php_pcre_jit_free_unused_memo
++#define pcre_get_compiled_regex   php_pcre_get_compiled_regex
++#define pcre_stack_guard          php_pcre_stack_guard
++#define pcre_get_compiled_regex_e php_pcre_get_compiled_regex_e
++#define pcre_globals_id           php_pcre_globals_id
++#define pcre_jit_stack_alloc      php_pcre_jit_stack_alloc
++#define pcre_free_study           php_pcre_free_study
++#define pcre_assign_jit_stack     php_pcre_assign_jit_stack
++#define pcre_jit_exec             php_pcre_jit
+ #define pcre_compile			php_pcre_compile
+ #define pcre_compile2			php_pcre_compile2
+ #define pcre_copy_substring		php_pcre_copy_substring

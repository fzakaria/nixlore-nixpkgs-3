From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] weechat: allow specifying dicts for spellchecking
Date: Tue, 03 Apr 2018 13:35:27 +0000
Message-ID: <38393.patch.dce15d0a6423@nixpkgs.nixlore.dev>
In-Reply-To: <38393@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393/commits/dce15d0a64231efd5c8eb12e8a8e1484b97832c2
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use as so:

```nix
weechat = super.weechat.override {
  weechatEnchantHunspellDicts = [pkgs.hunspellDicts.en-us];
}
```

```nix
weechat = super.weechat.override {
  weechatAspellDicts = [pkgs.aspellDicts.en];
}
```
---
 .../networking/irc/weechat/default.nix        | 24 +++++-
 .../networking/irc/weechat/dict-dir.patch     | 85 +++++++++++++++++++
 2 files changed, 108 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/irc/weechat/dict-dir.patch

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 507da9b38617..a72ceae35a54 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -5,17 +5,23 @@
 , cmake, makeWrapper, libobjc, libresolv, libiconv
 , writeScriptBin, symlinkJoin # for withPlugins
 , asciidoctor # manpages
+, buildEnv
 , guileSupport ? true, guile
 , luaSupport ? true, lua5
 , perlSupport ? true, perl
 , pythonSupport ? true, pythonPackages
 , rubySupport ? true, ruby
 , tclSupport ? true, tcl
-, useEnchant ? false
+, weechatAspellDicts ? [] # A list of derivations from pkgs.aspellDicts
+, weechatEnchantHunspellDicts ? [] # A list of derivations from pkgs.hunspellDicts
+, useEnchant ? (weechatEnchantHunspellDicts != [])
 , extraBuildInputs ? []
 , configure ? { availablePlugins, ... }: { plugins = builtins.attrValues availablePlugins; }
 , runCommand }:
 
+assert (weechatAspellDicts != []) -> !useEnchant;
+assert (weechatEnchantHunspellDicts != []) -> useEnchant;
+
 let
   inherit (pythonPackages) python pycrypto pync;
   plugins = [
@@ -28,6 +34,16 @@ let
   ];
   enabledPlugins = builtins.filter (p: p.enabled) plugins;
 
+  aspellDictEnv = buildEnv{
+    name = "weechat-aspell-dicts";
+    paths = weechatAspellDicts;
+  };
+
+  enchantHunspellDictEnv = buildEnv{
+    name = "weechat-enchant-hunspell-dicts";
+    paths = weechatEnchantHunspellDicts;
+  };
+
   weechat =
     assert lib.all (p: p.enabled -> ! (builtins.elem null p.buildInputs)) plugins;
     stdenv.mkDerivation rec {
@@ -39,6 +55,10 @@ let
         sha256 = "0jd1l67k2k44xmfv0a71im3j4v0gss3a6bd5s84nj3f7lqnfmqdn";
       };
 
+      patches = [
+        ./dict-dir.patch
+      ];
+
       outputs = [ "out" "man" ] ++ map (p: p.name) enabledPlugins;
 
       enableParallelBuilding = true;
@@ -47,6 +67,8 @@ let
         "-DENABLE_DOC=ON"
         "-DENABLE_ENCHANT=${if useEnchant then "ON" else "OFF"}"
       ]
+        ++ optional (weechatAspellDicts != []) "-DASPELL_DICT_DIR=\"${aspellDictEnv}/lib/aspell\""
+        ++ optional (weechatEnchantHunspellDicts != []) "-DENCHANT_MYSPELL_DICT_DIR=\"${enchantHunspellDictEnv}/share/hunspell\""
         ++ optionals stdenv.isDarwin ["-DICONV_LIBRARY=${libiconv}/lib/libiconv.dylib" "-DCMAKE_FIND_FRAMEWORK=LAST"]
         ++ map (p: "-D${p.cmakeFlag}=" + (if p.enabled then "ON" else "OFF")) plugins
         ;
diff --git a/pkgs/applications/networking/irc/weechat/dict-dir.patch b/pkgs/applications/networking/irc/weechat/dict-dir.patch
new file mode 100644
index 000000000000..773ebf3b8331
--- /dev/null
+++ b/pkgs/applications/networking/irc/weechat/dict-dir.patch
@@ -0,0 +1,85 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7fb7d0620..e59a36c47 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -114,6 +114,14 @@ option(ENABLE_MAN        "Enable build of man page"                  OFF)
+ option(ENABLE_DOC        "Enable build of documentation"             OFF)
+ option(ENABLE_TESTS      "Enable tests"                              OFF)
+ 
++if(DEFINED ASPELL_DICT_DIR)
++  add_definitions(-DASPELL_DICT_DIR=${ASPELL_DICT_DIR})
++endif()
++
++if(DEFINED ENCHANT_MYSPELL_DICT_DIR)
++  add_definitions(-DENCHANT_MYSPELL_DICT_DIR=${ENCHANT_MYSPELL_DICT_DIR})
++endif()
++
+ # option WEECHAT_HOME
+ if(NOT DEFINED WEECHAT_HOME OR "${WEECHAT_HOME}" STREQUAL "")
+   set(WEECHAT_HOME "~/.weechat")
+diff --git a/src/plugins/aspell/weechat-aspell-command.c b/src/plugins/aspell/weechat-aspell-command.c
+index 5d4c0cc6c..fcae73ac9 100644
+--- a/src/plugins/aspell/weechat-aspell-command.c
++++ b/src/plugins/aspell/weechat-aspell-command.c
+@@ -159,6 +159,9 @@ weechat_aspell_command_speller_list_dicts ()
+                                NULL);
+ #else
+     config = new_aspell_config();
++#ifdef ASPELL_DICT_DIR
++    aspell_config_replace (config, "dict-dir", ASPELL_DICT_DIR);
++#endif
+     list = get_aspell_dict_info_list (config);
+     elements = aspell_dict_info_list_elements (list);
+ 
+diff --git a/src/plugins/aspell/weechat-aspell-completion.c b/src/plugins/aspell/weechat-aspell-completion.c
+index 12a8f1470..a6c43d907 100644
+--- a/src/plugins/aspell/weechat-aspell-completion.c
++++ b/src/plugins/aspell/weechat-aspell-completion.c
+@@ -107,6 +107,9 @@ weechat_aspell_completion_dicts_cb (const void *pointer, void *data,
+                                completion);
+ #else
+     config = new_aspell_config ();
++#ifdef ASPELL_DICT_DIR
++    aspell_config_replace (config, "dict-dir", ASPELL_DICT_DIR);
++#endif
+     list = get_aspell_dict_info_list (config);
+     elements = aspell_dict_info_list_elements (list);
+ 
+diff --git a/src/plugins/aspell/weechat-aspell-speller.c b/src/plugins/aspell/weechat-aspell-speller.c
+index 52bde0163..7d1917de6 100644
+--- a/src/plugins/aspell/weechat-aspell-speller.c
++++ b/src/plugins/aspell/weechat-aspell-speller.c
+@@ -65,6 +65,9 @@ weechat_aspell_speller_dict_supported (const char *lang)
+     rc = 0;
+ 
+     config = new_aspell_config ();
++#ifdef ASPELL_DICT_DIR
++    aspell_config_replace (config, "dict-dir", ASPELL_DICT_DIR);
++#endif
+     list = get_aspell_dict_info_list (config);
+     elements = aspell_dict_info_list_elements (list);
+ 
+@@ -163,6 +166,9 @@ weechat_aspell_speller_new (const char *lang)
+     /* create a speller instance for the newly created cell */
+     config = new_aspell_config();
+     aspell_config_replace (config, "lang", lang);
++#ifdef ASPELL_DICT_DIR
++    aspell_config_replace (config, "dict-dir", ASPELL_DICT_DIR);
++#endif
+ #endif /* USE_ENCHANT */
+ 
+     /* apply all options */
+diff --git a/src/plugins/aspell/weechat-aspell.c b/src/plugins/aspell/weechat-aspell.c
+index 376762b3a..4aee18b6a 100644
+--- a/src/plugins/aspell/weechat-aspell.c
++++ b/src/plugins/aspell/weechat-aspell.c
+@@ -1049,6 +1049,9 @@ weechat_plugin_init (struct t_weechat_plugin *plugin, int argc, char *argv[])
+     broker = enchant_broker_init ();
+     if (!broker)
+         return WEECHAT_RC_ERROR;
++#ifdef ENCHANT_MYSPELL_DICT_DIR
++    enchant_broker_set_param(broker, "enchant.myspell.dictionary.path", ENCHANT_MYSPELL_DICT_DIR);
++#endif
+ #endif /* USE_ENCHANT */
+ 
+     if (!weechat_aspell_speller_init ())

From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] weechat: remove weechat prefix from parameter name
Date: Tue, 03 Apr 2018 13:35:29 +0000
Message-ID: <38393.patch.6da6e30fc517@nixpkgs.nixlore.dev>
In-Reply-To: <38393@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393/commits/6da6e30fc51791d07e86626ad67a16f6f67b9bb0
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/weechat/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 6849151cf6a8..4fc02490ea56 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -12,13 +12,13 @@
 , pythonSupport ? true, pythonPackages
 , rubySupport ? true, ruby
 , tclSupport ? true, tcl
-, weechatEnchantHunspellDicts ? [] # A list of derivations from pkgs.hunspellDicts
-, useEnchant ? (weechatEnchantHunspellDicts != [])
+, enchantHunspellDicts ? [] # A list of derivations from pkgs.hunspellDicts
+, useEnchant ? (enchantHunspellDicts != [])
 , extraBuildInputs ? []
 , configure ? { availablePlugins, ... }: { plugins = builtins.attrValues availablePlugins; }
 , runCommand }:
 
-assert (weechatEnchantHunspellDicts != []) -> useEnchant;
+assert (enchantHunspellDicts != []) -> useEnchant;
 
 let
   inherit (pythonPackages) python pycrypto pync;
@@ -34,7 +34,7 @@ let
 
   enchantHunspellDictEnv = buildEnv{
     name = "weechat-enchant-hunspell-dicts";
-    paths = weechatEnchantHunspellDicts;
+    paths = enchantHunspellDicts;
   };
 
   weechat =
@@ -61,7 +61,7 @@ let
         "-DENABLE_ENCHANT=${if useEnchant then "ON" else "OFF"}"
         "-DASPELL_DICT_DIR=\"${aspell}/lib/aspell\""
       ]
-        ++ optional (weechatEnchantHunspellDicts != []) "-DENCHANT_MYSPELL_DICT_DIR=\"${enchantHunspellDictEnv}/share/hunspell\""
+        ++ optional (enchantHunspellDicts != []) "-DENCHANT_MYSPELL_DICT_DIR=\"${enchantHunspellDictEnv}/share/hunspell\""
         ++ optionals stdenv.isDarwin ["-DICONV_LIBRARY=${libiconv}/lib/libiconv.dylib" "-DCMAKE_FIND_FRAMEWORK=LAST"]
         ++ map (p: "-D${p.cmakeFlag}=" + (if p.enabled then "ON" else "OFF")) plugins
         ;

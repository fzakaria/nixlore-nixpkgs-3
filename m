From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] weechat: use aspellWithDicts to get dict paths
Date: Tue, 03 Apr 2018 13:35:28 +0000
Message-ID: <38393.patch.28461a7f7d28@nixpkgs.nixlore.dev>
In-Reply-To: <38393@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393/commits/28461a7f7d28ec57468207c0d7327fa494b6b66b
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use like this now:

```nix
weechat = super.weechat.override {
  aspell = pkgs.aspellWithDicts (ps: [ps.en]);
};
```
---
 pkgs/applications/networking/irc/weechat/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index a72ceae35a54..6849151cf6a8 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -12,14 +12,12 @@
 , pythonSupport ? true, pythonPackages
 , rubySupport ? true, ruby
 , tclSupport ? true, tcl
-, weechatAspellDicts ? [] # A list of derivations from pkgs.aspellDicts
 , weechatEnchantHunspellDicts ? [] # A list of derivations from pkgs.hunspellDicts
 , useEnchant ? (weechatEnchantHunspellDicts != [])
 , extraBuildInputs ? []
 , configure ? { availablePlugins, ... }: { plugins = builtins.attrValues availablePlugins; }
 , runCommand }:
 
-assert (weechatAspellDicts != []) -> !useEnchant;
 assert (weechatEnchantHunspellDicts != []) -> useEnchant;
 
 let
@@ -34,11 +32,6 @@ let
   ];
   enabledPlugins = builtins.filter (p: p.enabled) plugins;
 
-  aspellDictEnv = buildEnv{
-    name = "weechat-aspell-dicts";
-    paths = weechatAspellDicts;
-  };
-
   enchantHunspellDictEnv = buildEnv{
     name = "weechat-enchant-hunspell-dicts";
     paths = weechatEnchantHunspellDicts;
@@ -66,8 +59,8 @@ let
         "-DENABLE_MAN=ON"
         "-DENABLE_DOC=ON"
         "-DENABLE_ENCHANT=${if useEnchant then "ON" else "OFF"}"
+        "-DASPELL_DICT_DIR=\"${aspell}/lib/aspell\""
       ]
-        ++ optional (weechatAspellDicts != []) "-DASPELL_DICT_DIR=\"${aspellDictEnv}/lib/aspell\""
         ++ optional (weechatEnchantHunspellDicts != []) "-DENCHANT_MYSPELL_DICT_DIR=\"${enchantHunspellDictEnv}/share/hunspell\""
         ++ optionals stdenv.isDarwin ["-DICONV_LIBRARY=${libiconv}/lib/libiconv.dylib" "-DCMAKE_FIND_FRAMEWORK=LAST"]
         ++ map (p: "-D${p.cmakeFlag}=" + (if p.enabled then "ON" else "OFF")) plugins

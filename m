From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: dont warn loaOf for home-manager namespace
Date: Mon, 13 Jan 2020 00:06:11 +0000
Message-ID: <77575.c573473289@nixpkgs.nixlore.dev>
In-Reply-To: <77575@nixpkgs.nixlore.dev>
References: <77575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77575#issuecomment-573473289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not have time to test it right now but the following might be sufficient:
```patch
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -329,57 +329,18 @@ rec {
     # List or attribute set of ...
     loaOf = elemType:
       let
-        convertAllLists = loc: defs:
+        convertAllLists = nameAttrs: loc: defs:
           let
             padWidth = stringLength (toString (length defs));
             unnamedPrefix = i: "unnamed-" + fixedWidthNumber padWidth i + ".";
           in
-            imap1 (i: convertIfList loc (unnamedPrefix i)) defs;
-        convertIfList = loc: unnamedPrefix: def:
+            imap1 (i: convertIfList nameAttrs loc (unnamedPrefix i)) defs;
+        anyString = placeholder "name";
+        convertIfList = nameAttrs: loc: unnamedPrefix: def:
           if isList def.value then
             let
               padWidth = stringLength (toString (length def.value));
               unnamed = i: unnamedPrefix + fixedWidthNumber padWidth i;
-              anyString = placeholder "name";
-              nameAttrs = [
-                { path = [ "environment" "etc" ];
-                  name = "target";
-                }
-                { path = [ "containers" anyString "bindMounts" ];
-                  name = "mountPoint";
-                }
-                { path = [ "programs" "ssh" "knownHosts" ];
-                  # hostNames is actually a list so we would need to handle it only when singleton
-                  name = "hostNames";
-                }
-                { path = [ "fileSystems" ];
-                  name = "mountPoint";
-                }
-                { path = [ "boot" "specialFileSystems" ];
-                  name = "mountPoint";
-                }
-                { path = [ "services" "znapzend" "zetup" ];
-                  name = "dataset";
-                }
-                { path = [ "services" "znapzend" "zetup" anyString "destinations" ];
-                  name = "label";
-                }
-                { path = [ "services" "geoclue2" "appConfig" ];
-                  name = "desktopID";
-                }
-                { path = [ "home-manager" "users" anyString "programs" "ssh" "matchBlocks" ];
-                  name = "host"; # https://github.com/rycee/home-manager/blob/e8dbc3561373b68d12decb3c0d7c1ba245f138f7/modules/programs/ssh.nix#L265
-                }
-                { path = [ "home-manager" "users" anyString "home" "file" ];
-                  name = "target"; # https://github.com/rycee/home-manager/blob/0e9b7aab3c6c27bf020402e0e2ef20b65c040552/modules/files.nix#L33
-                }
-                { path = [ "home-manager" "users" anyString "xdg" "configFile" ];
-                  name = "target"; # https://github.com/rycee/home-manager/blob/54de0e1d79a1370e57a8f23bef89f99f9b92ab67/modules/misc/xdg.nix#L41
-                }
-                { path = [ "home-manager" "users" anyString "xdg" "dataFile" ];
-                  name = "target"; # https://github.com/rycee/home-manager/blob/54de0e1d79a1370e57a8f23bef89f99f9b92ab67/modules/misc/xdg.nix#L58
-                }
-              ];
               matched = let
                 equals = a: b: b == anyString || a == b;
                 fallback = { name = "name"; };
@@ -430,12 +391,45 @@ rec {
               lib.warn msg res
           else
             def;
+
+        mergeLoaOf = rec {
+          _anyString = anyString;
+          __nameAttrs = [
+            { path = [ "environment" "etc" ];
+              name = "target";
+            }
+            { path = [ "containers" anyString "bindMounts" ];
+              name = "mountPoint";
+            }
+            { path = [ "programs" "ssh" "knownHosts" ];
+              # hostNames is actually a list so we would need to handle it only when singleton
+              name = "hostNames";
+            }
+            { path = [ "fileSystems" ];
+              name = "mountPoint";
+            }
+            { path = [ "boot" "specialFileSystems" ];
+              name = "mountPoint";
+            }
+            { path = [ "services" "znapzend" "zetup" ];
+              name = "dataset";
+            }
+            { path = [ "services" "znapzend" "zetup" anyString "destinations" ];
+              name = "label";
+            }
+            { path = [ "services" "geoclue2" "appConfig" ];
+              name = "desktopID";
+            }
+          ];
+          _mergeWithNameAttrs = nameAttrs: loc: defs: attrOnly.merge loc (convertAllLists nameAttrs loc defs);
+          __functor = self: _mergeWithNameAttrs __nameAttrs;
+        };
         attrOnly = attrsOf elemType;
       in mkOptionType rec {
         name = "loaOf";
         description = "list or attribute set of ${elemType.description}s";
         check = x: isList x || isAttrs x;
-        merge = loc: defs: attrOnly.merge loc (convertAllLists loc defs);
+        merge = mergeLoaOf;
         emptyValue = { value = {}; };
         getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name?>"]);
         getSubModules = elemType.getSubModules;
```

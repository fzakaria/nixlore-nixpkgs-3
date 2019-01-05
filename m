From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dconf-0.30.1.drv fails to build with linker error on macOS
Date: Sat, 05 Jan 2019 01:50:14 +0000
Message-ID: <53307.c451617691@nixpkgs.nixlore.dev>
In-Reply-To: <53307@nixpkgs.nixlore.dev>
References: <53307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53307#issuecomment-451617691
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be able to apply the following patch but what GSettings backend would be used on Darwin then:

```diff
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -420,7 +420,7 @@
   findXMLCatalogs = makeSetupHook { } ../build-support/setup-hooks/find-xml-catalogs.sh;
 
   wrapGAppsHook = makeSetupHook {
-    deps = [ gnome3.dconf.lib gnome3.gtk librsvg makeWrapper ];
+    deps = stdenv.optional (!stdenv.isDarwin) gnome3.dconf.lib ++ [ gnome3.gtk librsvg makeWrapper ];
   } ../build-support/setup-hooks/wrap-gapps-hook.sh;
 
   separateDebugInfo = makeSetupHook { } ../build-support/setup-hooks/separate-debug-info.sh;

```

Actually, I doubt even the current state works – dconf requires a daemon running to work.

Could someone please try the following commands on Darwin:

```ShellSession
$ curl -L https://gist.github.com/jtojnar/bc099cd01b924e30fcd43de5d72b9afc/raw/0a780dacc378e58fc69c53c98fc6b8e4abd1caae/gsettings-test.nix > gsettings-test.nix
$ nix-build gsettings-test.nix
$ env G_MESSAGES_DEBUG=all result/test 
```

From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME characters not launcable via GNOME shell
Date: Fri, 02 Feb 2018 10:24:30 +0000
Message-ID: <31168.c362547440@nixpkgs.nixlore.dev>
In-Reply-To: <31168@nixpkgs.nixlore.dev>
References: <31168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-362547440
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the last comment; I think I now know what is going on  (please correct me if I'm wrong):

> gnome-shell uses a dbus service, which executes $out/share/org.gnome.Characters/org.gnome.Characters
>
> that output is not wrapped, causing a crash when run
>
> wrapping that output (with wrapGAppsHook) results in the gsettings schema issue

Moving on, I think I have a patch.  I fix the `program_name` in `gnome3.gjs` with the following patch:

```diff
diff --git a/gjs/console.cpp b/gjs/console.cpp
index 61e8c77..611049e 100644
--- a/gjs/console.cpp
+++ b/gjs/console.cpp
@@ -280,6 +280,16 @@ main(int argc, char **argv)
         program_name = gjs_argv[1];
     }
 
+
+    /* Replace ".X-wrapped" with "X" */
+    g_warning ("argv[0] orig  = %s\n", program_name);
+    GRegex * regex = g_regex_new ("\\.([^/]+)-wrapped", (GRegexCompileFlags) 0, (GRegexMatchFlags) 0, NULL);
+    gchar * new_program_name = g_regex_replace(regex, program_name, strlen (program_name), 0, "\\1", (GRegexMatchFlags) 0, NULL);
+    g_free ((gpointer) program_name);
+    program_name = new_program_name;
+    g_warning ("argv[0] = %s\n", new_program_name);
+
+
     /* This should be removed after a suitable time has passed */
     check_script_args_for_stray_gjs_args(script_argc, script_argv);
 ```

I then also ensure that wrapGAppsHook is run for the `gnome3.gnome-characters` package:

```diff
diff --git a/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix b/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix
index a354c4f631..e04602bb95 100644
--- a/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix
+++ b/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix
@@ -10,6 +10,14 @@ stdenv.mkDerivation rec {
     librsvg gnome3.gsettings_desktop_schemas gnome3.defaultIconTheme
   ];
 
+  postFixup = ''
+    for f in "$out/share/org.gnome.Characters/org.gnome.Characters" \
+      "$out/share/org.gnome.Characters/org.gnome.Characters.BackgroundService"
+    do
+      wrapProgram "$f" "''${gappsWrapperArgs[@]}"
+    done
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://wiki.gnome.org/Design/Apps/CharacterMap;
     description = "Simple utility application to find and insert unusual characters";
```

I think this works.  I've tested by running the dbus service files myself.

I don't know how to test with gnome-shell.  Gnome-shell seems to require the package to be installed system wide; probably because dbus is a system wide thing (relying tje `.service` files the system environment).

I'd be interested in opinions for this approach.

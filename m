From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] GNOME: 3.22 -> 3.24
Date: Wed, 19 Jul 2017 12:28:57 +0000
Message-ID: <26879.c316370075@nixpkgs.nixlore.dev>
In-Reply-To: <26879@nixpkgs.nixlore.dev>
References: <26879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26879#issuecomment-316370075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the branch and it does not work. Cursor flashes in the middle of the screen for a fraction of the second and then GDM is immediately killed. From journal, it looks like gnome shell requires `librsvg` introspection.
```
Jul 19 13:50:09 kaiser .gnome-shell-wr[1090]: JS ERROR: Error: Requiring Rsvg, version none: Typelib file for namespace 'Rsvg' (any version) not found
                                              @resource:///org/gnome/shell/ui/padOsd.js:8:7
                                              @resource:///org/gnome/shell/ui/windowManager.js:20:7
                                              @resource:///org/gnome/shell/ui/workspace.js:19:7
                                              @resource:///org/gnome/shell/ui/appDisplay.js:26:7
                                              @resource:///org/gnome/shell/ui/dash.js:13:7
                                              @resource:///org/gnome/shell/ui/overviewControls.js:10:7
                                              @resource:///org/gnome/shell/ui/overview.js:20:7
                                              @resource:///org/gnome/shell/ui/legacyTray.js:12:7
                                              @resource:///org/gnome/shell/ui/main.js:23:7
                                              @<main>:1:31
Jul 19 13:50:09 kaiser .gnome-shell-wr[1090]: Execution of main.js threw exception: JS_EvaluateScript() failed
Jul 19 13:50:09 kaiser org.gnome.Shell.desktop[1090]: (EE)
Jul 19 13:50:09 kaiser org.gnome.Shell.desktop[1090]: Fatal server error:
Jul 19 13:50:09 kaiser org.gnome.Shell.desktop[1090]: (EE) failed to read Wayland events: Connection reset by peer
Jul 19 13:50:09 kaiser org.gnome.Shell.desktop[1090]: (EE)
Jul 19 13:50:09 kaiser gnome-session[1085]: gnome-session-binary[1085]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Jul 19 13:50:09 kaiser gnome-session-binary[1085]: Unrecoverable failure in required component org.gnome.Shell.desktop
Jul 19 13:50:09 kaiser gnome-session-binary[1085]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
```

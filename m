From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Tue, 24 Jul 2018 13:39:53 +0000
Message-ID: <43992.c407410151@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-407410151
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a closer look at how LightDM and NixOS sets up the environment and launches sessions. I'll try to lay out things here for some hopefully shared clarity.

#### The current model

LightDM launches sessions like this ([the same thing goes for sddm](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix#L52)):

1.It extracts the `Exec` command of the selected .desktop session file
2. It passes the command to its `session-wrapper` script which is expected to exec the passed command: https://wiki.ubuntu.com/LightDM#Adding_System_Hooks

NixOS takes control by setting the `session-wrapper` to [`services.xserver.displayManagar.session.script`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/lightdm.nix#L52), ie. the huge [`xsession`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L31) script.

The Exec command is by convention [`${cfg.displayManager.session.script} "${n}"`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L196), where `${n}` is the name of the desktop environment (optionally concatted with `+wm-name`).

So lightdm will normally launch something like this: `/nix/store/*xsession /nix/store/*xsession plasma5`. Which is reduced to the `/nix/store/*xsession plasma5` by [this line of code](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L57):
```bash
      if [ "''${1:0:1}" = "/" ]; then eval exec "$1" "$2" ; fi
```
The `xsession` script will then extract the desktop environment name from the first argument and run the start script ([relevant code](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L160)).

#### Using upstream sessions

When using the upstream gnome.desktop session the above will simply reduce to executing `/nix/store/*gnome-session*/bin/gnome-session`, skipping `. /etc/profile` etc.

By applying this rather naive fix the gnome shell session is launched with at least $PATH etc. correctly set up (works with sddm too, which I think is an improvement #24298):
```diff
modified   nixos/modules/services/x11/display-managers/default.nix
@@ -32,6 +32,8 @@ let
     ''
       #! ${pkgs.bash}/bin/bash
 
+      . /etc/profile
+
       # Expected parameters:
       #   $1 = <desktop-manager>+<window-manager>
 
@@ -59,7 +61,6 @@ let
       # Now it should be safe to assume that the script was called with the
       # expected parameters.
 
-      . /etc/profile
       cd "$HOME"
 
       # The first argument of this script is the session type.
```
#### Actual solution?

The underlying problem seems to be that we're not using the session's `Exec` command to launch sessions as expected, making upstream sessions difficult. We're instead using [`session.start`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/plasma5.nix#L43) to do the actual launching through a big case statement in `xsession`.

We could create a proper `session-wrapper` which _only_ sets up the environment and then launches the session's `Exec` command. For legacy purposes the `Exec` command would be a reduced `xsession` script mostly containing a big case statement to select the correct session, ie. starting somewhere [around here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L149).

This should allow us to handle both legacy and upstream sessions I think.

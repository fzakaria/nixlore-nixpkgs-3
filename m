From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Wed, 04 Mar 2020 22:51:50 +0000
Message-ID: <80865.c594911293@nixpkgs.nixlore.dev>
In-Reply-To: <80865@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#issuecomment-594911293
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having a simple script verifying that the setting apply in different environments (i3, Sway, Plasma, GNOME Shell) should be good.

Something like https://github.com/NixOS/nixpkgs/blob/ef34994d9a4407954c2207b3e72cb3a16fc9be56/nixos/tests/fontconfig-default-fonts.nix#L28-L31

Looking at https://lazka.github.io/pgi-docs/#Gtk-3.0/classes/Settings.html#Gtk.Settings.props.gtk_theme_name, I would expect something like this to work but it does not seem to:

```
nix-shell -p gobject-introspection -p gtk3 -p 'python3.withPackages (p: with p; [pygobject3])' --run "python3 -c \"import gi; gi.require_version('Gtk', '3.0'); from gi.repository import Gtk; s = Gtk.Settings.get_default(); print(s.props.gtk_theme_name)\""
```

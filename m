From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Sat, 24 Nov 2018 13:43:11 +0000
Message-ID: <50959.c441368824@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441368824
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to get rid of the wrapGAppsHook requirement, you will need to do the same thing GNOME extensions do: prepend `Gtk` and the typelibs it depends on (`Cairo`, `Pango`…) to `GIRepository` search path:  https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/core/gnome-shell-extensions/fix_gmenu.patch
It needs to be done in this file: https://github.com/matplotlib/matplotlib/blob/master/lib/matplotlib/backends/_gtk3_compat.py

If the libraries also call file chooser dialogue, it will be even harder and will require patching GTK with GSettings schema paths.

Like this: https://github.com/NixOS/nixpkgs/blob/984285355a57145561a5a1cb049b3a3170f87532/pkgs/applications/backup/deja-dup/hardcode-gsettings.patch

In https://gitlab.gnome.org/GNOME/gtk/blob/master/gtk/gtkfilechooserutils.c#L458

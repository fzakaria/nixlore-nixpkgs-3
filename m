From: "lePerdu" <lePerdu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm can't start a GNOME wayland session
Date: Wed, 10 Apr 2019 01:48:17 +0000
Message-ID: <56342.c481501741@nixpkgs.nixlore.dev>
In-Reply-To: <56342@nixpkgs.nixlore.dev>
References: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342#issuecomment-481501741
X-GitHub-Login: lePerdu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't specific to LightDM: GDM does the same thing for me. I don't know how all of the XSession stuff works, but I looked at the .desktop files in `/nix/store/...gnome-session...` (`xsessions/gnome.desktop`, `xsessions/gnome-xorg.desktop`, and `wayland-sessions/gnome.desktop`) and found them identical except for the "Name" field. Am I missing something, or should the "Exec" fields (and possibly others) be different for the XOrg and Wayland sessions?

EDIT: The corresponding files are the same in Fedora (which runs the Wayland session), so I guess that isn't the problem (GDM still runs the X session for both in NixOS, however)

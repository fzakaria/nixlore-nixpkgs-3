From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Sat, 03 Feb 2018 09:20:09 +0000
Message-ID: <32806.c362793012@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-362793012
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation I got Gnome 3.26 up and running from a tty without removing networkmanager support from the build:
```
XDG_SESSION_TYPE=wayland dbus-run-session $(nix-build --no-out-link '<nixpkgs>' -A gnome3.gnome_session)/bin/gnome-session
```
Seems to run without any obvious issues.

Simply adding `XDG_SESSION_TYPE=wayland` to the existing session script doesn't seem to work though.

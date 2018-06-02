From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Sat, 02 Jun 2018 06:54:26 +0000
Message-ID: <32806.c394064062@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-394064062
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I am running gnome+wayland, though not from GDM, but started manually like that:
[run_gnome_session.nixsh]
```
#! /usr/bin/env nix-shell
#! nix-shell -p glib.dev -i bash
XDG_SESSION_TYPE=wayland dbus-run-session $(nix-build '<nixpkgs>' -A gnome3.gnome_session)/bin/gnome-session
```
[.profile]
```
if [[ `tty` = /dev/tty1 ]]
then
	while true
	do	
		echo "=========================== STARTING GNOME SHELL ================================="
		/home/balsoft/run_gnome_session.nixsh
		echo "=========================== EXITING GNOME SHELL =================================="
	done
fi
```

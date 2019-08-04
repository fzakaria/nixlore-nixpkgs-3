From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Sun, 04 Aug 2019 10:34:31 +0000
Message-ID: <64985.c517992043@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-517992043
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, it worked!

```
[thedavidmeister@nixos:~/nixpkgs]$ sudo utsushi 

(utsushi-scan-gtkmm:13346): Gtk-WARNING **: 20:28:30.536: Unable to locate theme engine in module_path: "adwaita",

(utsushi-scan-gtkmm:13346): Gtk-WARNING **: 20:28:41.519: Could not find the icon 'inode-directory'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases

```

_but_ i had to add the `imagemagick` to my `configuration.nix` manually

is there a way to tell nix that this is a runtime dependency that needs to be installed for `utsushi` to work?

@symphorien

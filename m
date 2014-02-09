From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Sun, 09 Feb 2014 14:23:05 +0000
Message-ID: <1718.c34575090@nixpkgs.nixlore.dev>
In-Reply-To: <1718@nixpkgs.nixlore.dev>
References: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718#issuecomment-34575090
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, the drv file looks like:

```
:: ([(String, FilePath, String, String)], [(FilePath, [String])], [FilePath], String, FilePath, [String], [(String, String)])
```

My guess is the second element is a list of dependencies, one of which is

```
/nix/store/60mp6z2pmqry3vzcalr1xlazmpfckcmj-gtk+-3.8.8.drv
```

Which notably is GTK+ version 3, whereas it seems it's GTK+ version 2 that has the `gtk-builder-convert` script.

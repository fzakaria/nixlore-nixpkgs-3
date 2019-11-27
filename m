From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 15:48:27 +0000
Message-ID: <71300.c559143237@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559143237
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is another hypothesis:

The `TERMINFO_DIRS`'s (colon separated path list) first path is invalid when alacritty is installed via `environment.systemPackages` as the path is `~/.nix-profile/share/terminfo`. When `unibilium` reaches an invalid path it stops.

```
$ ls ~/.nix-profile/share/terminfo
ls: cannot access '~/.nix-profile/share/terminfo': No such file or directory
```

So if this is true, there are 2 fixes, make so that the `TERMINFO_DIRS` environment variable only contains valid paths or make it so `unibilium` doesn't stop on invalid paths.

Obvious it would be best if the 2 fixes are applied.

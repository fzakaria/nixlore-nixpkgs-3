From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtpass: 1.1.0 -> 1.1.1
Date: Mon, 25 Apr 2016 12:29:46 +0000
Message-ID: <14968.c214294528@nixpkgs.nixlore.dev>
In-Reply-To: <14968@nixpkgs.nixlore.dev>
References: <14968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14968#issuecomment-214294528
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@annejan `make install` currently only copies the qtpass binary to `$PREFIX/qtpass`. It would be great if it could create a FHS structure below `$PREFIX` and include auxiliary files like `qtpass.desktop` and the icon files. Just like this nix derivation does:

```
qtpass -> $PREFIX/bin/qtpass
qtpass.desktop -> $PREFIX/share/applications/qtpass.desktop
artwork/icon.svg -> $PREFIX/share/icons/hicolor/scalable/apps/qtpass-icon.svg # better call it qtpass.svg and change the name in the desktop file as well
```

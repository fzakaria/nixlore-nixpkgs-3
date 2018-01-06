From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arbtt doesn't build on unstable
Date: Sat, 06 Jan 2018 11:54:06 +0000
Message-ID: <33363.c355742135@nixpkgs.nixlore.dev>
In-Reply-To: <33363@nixpkgs.nixlore.dev>
References: <33363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33363#issuecomment-355742135
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure yet why this broke but...

It's possible to work around this in `configuration-nix.nix`

```
  X11 = overrideCabal super.X11 (drv: {
    librarySystemDepends = drv.librarySystemDepends ++ [ pkgs.xorg.libXScrnSaver ];
  });
```

And I have made a PR on cabal2nix for this.

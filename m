From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Fri, 11 Jan 2019 19:04:00 +0000
Message-ID: <53695.c453622879@nixpkgs.nixlore.dev>
In-Reply-To: <53695@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#issuecomment-453622879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should go to `XDG_DATA_DIRS` and that is what `wrapGAppsHook` with

```nix
  preFixup = ''
    gappsWrapperArgs+=(
      # Session file requirements (for finding desktop files)
      --prefix XDG_DATA_DIRS : "${gnome-panel}/share"
    )
  '';
```

would do. But that is pretty pointless use of `wrapGAppsHook`.

I suggest that you just add the `XDG_DATA_DIRS` for the required desktop files into the session script like in the initial gist, and move `wrapGAppsHook` to the `gnome-flashback` package for finding the GSettings schemas.

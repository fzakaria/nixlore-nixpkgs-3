From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Mon, 03 Sep 2018 10:08:12 +0000
Message-ID: <45935.c418067786@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-418067786
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Icon Theme Spec](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html) should be used. Basically, `icons` subdirectories of paths in `$XDG_DATA_DIRS` are checked for the icon.  Try something like

```
IFS=: for d in $XDG_DATA_DIRS; do
    find $d -name vlc.png -follow
done
```

I ran the `nix-build` command in nixpkgs checkout.

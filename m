From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.mint-y-icons: init at unstable-2020-03-21
Date: Mon, 23 Mar 2020 19:42:44 +0000
Message-ID: <83126.r379766309@nixpkgs.nixlore.dev>
In-Reply-To: <83126@nixpkgs.nixlore.dev>
References: <83126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83126#pullrequestreview-379766309
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this theme inherits hicolor-icon-theme and adwaita-icon-theme https://github.com/linuxmint/mint-y-icons/blob/4a958a678b0e3298b3190c3a46881c5cc73c12a8/usr/share/icons/Mint-Y-Red/index.theme#L3

so you need to propagate them.

You should also generate an icon cache like
```
postFixup =  ''
  gtk-update-icon-cache $out/share/icons/$directory
'';
```

which adds a native dependency on gtk3.

Lastly set `dontDropIconThemeCache = true;` so the setup-hook in gtk3 doesn't remove it.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Sun, 04 Aug 2019 11:01:56 +0000
Message-ID: <65860.rc310381874@nixpkgs.nixlore.dev>
In-Reply-To: <65860.patch.406fbdd67e4c@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.patch.406fbdd67e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310381874
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/surf-display/default.nix b/pkgs/desktops/surf-display/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    xorg.xmodmap
> +    xorg.xkbutils
> +    unclutter
> +  ];
> +
> +  patches = [ ./pdf-makefile.patch ];
> +
> +  fixupPhase = ''

```suggestion
  postFixup = ''
```

usually not a good idea to override that phase

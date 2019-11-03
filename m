From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mame: init at 0.215
Date: Sun, 03 Nov 2019 16:46:42 +0000
Message-ID: <72319.rc341861165@nixpkgs.nixlore.dev>
In-Reply-To: <72319.patch.d296e58f6dcf@nixpkgs.nixlore.dev>
References: <72319@nixpkgs.nixlore.dev> <72319.patch.d296e58f6dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72319#discussion_r341861165
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mame/default.nix b/pkgs/misc/emulators/mame/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  hardeningDisable = [ "fortify" ];
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=maybe-uninitialized" ];
> +
> +  makeFlags = [ "TOOLS=1" ];
> +
> +  buildInputs = [ SDL2 SDL2_ttf alsaLib qtbase.dev libXinerama ];

```suggestion
  buildInputs = [ SDL2 SDL2_ttf alsaLib qtbase libXinerama ];
```

shouldn't need to specify outputs.

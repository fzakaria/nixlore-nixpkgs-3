From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Sun, 27 Jan 2019 00:34:44 +0000
Message-ID: <54627.rc251217416@nixpkgs.nixlore.dev>
In-Reply-To: <54627.patch.b76e608ecc24@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.patch.b76e608ecc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r251217416
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      "-Dpulseaudio=${ if pulseSupport then "enabled" else "disabled" }"
> +      "-Dlibnl=${ if nlSupport then "enabled" else "fisabled" }"
> +    ];
> +
> +    postInstall = if swaySupport then ''
> +      wrapProgram $out/bin/waybar \
> +        --prefix PATH : "${sway}/bin"
> +    '' else "";

You can use `lib.optionalString` here.

From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Mon, 28 Jan 2019 14:26:27 +0000
Message-ID: <54627.rc251435294@nixpkgs.nixlore.dev>
In-Reply-To: <54627.rc251217431@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.rc251217431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r251435294
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      "-Ddbusmenu-gtk=${ if traySupport then "enabled" else "disabled" }"
> +      "-Dpulseaudio=${ if pulseSupport then "enabled" else "disabled" }"
> +      "-Dlibnl=${ if nlSupport then "enabled" else "fisabled" }"
> +    ];
> +
> +    postInstall = if swaySupport then ''
> +      wrapProgram $out/bin/waybar \
> +        --prefix PATH : "${sway}/bin"

This is no longer needed, at least with sway-beta. The latest version of the bar does not work with sway < 1.0 anyway, so I dropped the the ```postInstall``` step completely.

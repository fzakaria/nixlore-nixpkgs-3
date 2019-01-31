From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Thu, 31 Jan 2019 19:49:23 +0000
Message-ID: <54627.rc252814837@nixpkgs.nixlore.dev>
In-Reply-To: <54627.patch.b76e608ecc24@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.patch.b76e608ecc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r252814837
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      "-Ddbusmenu-gtk=${ if traySupport then "enabled" else "disabled" }"
> +      "-Dpulseaudio=${ if pulseSupport then "enabled" else "disabled" }"
> +      "-Dlibnl=${ if nlSupport then "enabled" else "disabled" }"
> +      "-Dout=${placeholder "out"}"
> +    ];
> +
> +    meta = with stdenv.lib; {
> +      description = "Highly customizable Wayland bar for Sway and Wlroots based compositors.";

```suggestion
      description = "Highly customizable Wayland bar for Sway and Wlroots based compositors";
```

From the [manual](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes):

>  Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.

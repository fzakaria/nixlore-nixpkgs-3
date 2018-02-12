From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 12 Feb 2018 18:36:43 +0000
Message-ID: <34167.rc167646939@nixpkgs.nixlore.dev>
In-Reply-To: <34167.patch.d1fbbb09bf52@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.patch.d1fbbb09bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r167646939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    intltool
> +
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    defaultIconTheme
> +    hicolor_icon_theme

Maybe also add comment that it is added for setup hook – or remove it, since it is propagated by `adwaita-icon-theme`.

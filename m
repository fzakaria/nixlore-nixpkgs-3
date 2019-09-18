From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Wed, 18 Sep 2019 16:18:30 +0000
Message-ID: <69031.rc325769704@nixpkgs.nixlore.dev>
In-Reply-To: <69031.rc325763188@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev> <69031.rc325763188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#discussion_r325769704
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
> @@ -19,9 +19,15 @@ with lib;
> [...]
> -    };
> +    environment.profileRelativeSessionVariables.XCURSOR_PATH = [
> +      "/share/icons"
> +      "/share/pixmaps"
> +    ];
> +
> +    environment.sessionVariables.XCURSOR_PATH = [
> +      "$HOME/.local/share/icons"

Yeah, but `$XDG_DATA_HOME` does not have to be set. In that case it should fallback to `$HOME/.local/share` (it is described in [`xdg-basedir-spec`](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html). Unfortunately, we cannot express that in PAM configuration – we can [only](https://github.com/NixOS/nixpkgs/blob/ab9f0b7f06a3e3497a93405e8680209291d2d22d/nixos/modules/config/system-environment.nix#L13) do `$HOME` and `$USER` variables; and `~` prefix which will be processed by Xcursor itself.

The optimal solution would be patching [Xcursor itself](https://gitlab.freedesktop.org/xorg/lib/libxcursor/blob/b84b5d100f193fda0630c4d6fa889cd3e05ca033/src/library.c#L31-47) to recognize basedir-spec, but yuck raw C.

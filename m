From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:32:53 +0000
Message-ID: <84122.rc405223681@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405223681
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -176,11 +188,12 @@ in
> [...]
> -            font="$(echo ${consoleEnv}/share/consolefonts/${cfg.font}.*)"
> -          ''}
> +          ${
> +            if substring 0 1 cfg.font == "/" then ''
> +              font="${cfg.font}"
> +            '' else ''
> +              font="$(echo ${consoleEnv}/share/consolefonts/${cfg.font}.*)"
> +            ''}

`if` shouldn't be expanded.

From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Wed, 15 Jan 2020 10:31:28 +0000
Message-ID: <53416.rc366801789@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc338546712@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc338546712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r366801789
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,543 @@
> [...]
> +            description = ''
> +              Django secret key. Generate one using `openssl rand -base64 45` for example.
> +            '';
> +            example = "6VhAWVKlqu/dJSdz6TVgEJn/cbbAidwsFvg9ddOwuPRssEs0OtzAhJxLcLVC";
> +          };
> +        };
> +
> +        musicDirectoryPath = mkOption {

It is more consistent with the funkwhaleEnvironment variable name (which is `MUSIC_DIRECTORY_PATH`), so IMO it should not be changed, because of consistency.

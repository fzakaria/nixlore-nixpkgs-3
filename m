From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: make daemon.conf configurable
Date: Mon, 05 Dec 2016 02:25:32 +0000
Message-ID: <20888.rc90795565@nixpkgs.nixlore.dev>
In-Reply-To: <20888.patch.459afcd0dee8@nixpkgs.nixlore.dev>
References: <20888@nixpkgs.nixlore.dev> <20888.patch.459afcd0dee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20888#discussion_r90795565
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -160,6 +167,31 @@ in {
>              if activated.
>            '';
>          };
> +
> +        resample-method = mkOption {
> +          type = types.str;

It's nicer to use an enum - there are only 27 possible values.

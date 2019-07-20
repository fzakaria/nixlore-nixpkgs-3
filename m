From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 20:25:41 +0000
Message-ID: <65092.rc305591937@nixpkgs.nixlore.dev>
In-Reply-To: <65092.rc305577105@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.rc305577105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305591937
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,47 @@
> [...]
> +        RestartSec = 12;
> +        DynamicUser = true;
> +        StateDirectory = "spotifyd";
> +        User = "spotifyd";
> +      };
> +    };
> +
> +    users.users.spotifyd = {

By setting `DynamicUser = true;` you are already creating an unprivileged user account independent of any other accounts so you don't need to explicitly declare it. `DynamicUser` is a pretty neat feature of `systemd`!

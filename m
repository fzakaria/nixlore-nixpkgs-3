From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Tue, 28 May 2019 01:35:42 +0000
Message-ID: <62113.rc287904277@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r287904277
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,114 @@
> [...]
> +      };
> +
> +    };
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +#    users.users.pixiecore = {

Am I correct in that you were using a user for the systemd service but then switched to root because of port < 1024 issues? Fortunately modern distros like NixOS allow you to run services which can bind to ports < 1024 without requiring root so I suggest you look into that as running services as root is highly discouraged if not necessary.

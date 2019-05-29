From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Wed, 29 May 2019 10:04:43 +0000
Message-ID: <62113.rc288489673@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r288489673
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,109 @@
> [...]
> +      };
> +
> +    };
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.pixiecore = {

@RaunoVV I'm starting to wonder if this service can run entirely without a dedicated user but instead take advantage of [DynamicUser](https://www.freedesktop.org/software/systemd/man/systemd.exec.html) instead.

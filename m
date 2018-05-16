From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: run api service and make socket activatable
Date: Wed, 16 May 2018 13:09:58 +0000
Message-ID: <40534.rc188617930@nixpkgs.nixlore.dev>
In-Reply-To: <40534.rc188211646@nixpkgs.nixlore.dev>
References: <40534@nixpkgs.nixlore.dev> <40534.rc188211646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40534#discussion_r188617930
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/rkt.nix b/nixos/modules/virtualisation/rkt.nix
> @@ -39,26 +47,97 @@ in
> [...]
> +          SocketUser = "root";
> +          SocketGroup = "root";
> +          RemoveOnStop = true;
> +        };
>        };
>      };
>  
> +    systemd.tmpfiles.rules = [

Could we maybe use the upstream file? `environment.etc."tmpfiles.d/rkt.conf".source = "${rkt}/lib/tmpfiles.d/rkt.conf";`?

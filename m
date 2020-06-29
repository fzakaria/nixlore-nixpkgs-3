From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Mon, 29 Jun 2020 00:54:05 +0000
Message-ID: <63899.rc446722376@nixpkgs.nixlore.dev>
In-Reply-To: <63899.rc361856347@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev> <63899.rc361856347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#discussion_r446722376
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -0,0 +1,28 @@
> [...]
> +      '';
> +    };
> +  };
> +  config=
> +    let
> +      cfg = config.programs.kdeconnect;
> +    in mkIf cfg.enable {
> +      environment.systemPackages = [cfg.package];

Maybe in a further commit

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Allow mutable shells for declarative users
Date: Tue, 02 Jun 2020 09:52:29 +0000
Message-ID: <41966.rc433757436@nixpkgs.nixlore.dev>
In-Reply-To: <41966.patch.a709b1a373b4@nixpkgs.nixlore.dev>
References: <41966@nixpkgs.nixlore.dev> <41966.patch.a709b1a373b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41966#discussion_r433757436
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -119,7 +119,7 @@ let
>        };
>  
>        shell = mkOption {
> -        type = types.either types.shellPackage types.path;
> +        type = types.nullOr (types.either types.shellPackage types.path);

Question: If I set a shell in nixos, does this override the user shell on every update?

From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] modules: use enum when relevant
Date: Sat, 05 Nov 2016 04:26:34 +0000
Message-ID: <20144.rc86657919@nixpkgs.nixlore.dev>
In-Reply-To: <20144.rc86651711@nixpkgs.nixlore.dev>
References: <20144@nixpkgs.nixlore.dev> <20144.rc86651711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20144#discussion_r86657919
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logcheck.nix b/nixos/modules/services/logging/logcheck.nix
> @@ -55,7 +55,7 @@ let
>  
>    levelOption = mkOption {
>      default = "server";
> -    type = types.str;
> +    type = types.enum [ "workstation" "server" "paranoid" ];
>      description = ''
>        Set the logcheck level. Either "workstation", "server", or "paranoid".

Good catch, I updated the commit.

Thank you!

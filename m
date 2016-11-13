From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types: loeOf -> listOf
Date: Sun, 13 Nov 2016 23:22:45 +0000
Message-ID: <20145.rc87725019@nixpkgs.nixlore.dev>
In-Reply-To: <20145.rc87717658@nixpkgs.nixlore.dev>
References: <20145@nixpkgs.nixlore.dev> <20145.rc87717658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20145#discussion_r87725019
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
> @@ -23,7 +23,7 @@ in
>          strings.  The latter is concatenated, interspersed with colon
>          characters.
>        '';
> -      type = types.attrsOf (types.loeOf types.str);
> +      type = with types; attrsOf (either str (listOf str));

The merge problem was partly adressed in https://github.com/NixOS/nixpkgs/pull/20228.
It is not perfect as it will not merge variables if they have a different type, maybe that is the problem you are facing?

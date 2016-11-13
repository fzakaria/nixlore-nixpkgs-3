From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types: loeOf -> listOf
Date: Sun, 13 Nov 2016 18:02:48 +0000
Message-ID: <20145.rc87717658@nixpkgs.nixlore.dev>
In-Reply-To: <20145.patch.31d1e7982157@nixpkgs.nixlore.dev>
References: <20145@nixpkgs.nixlore.dev> <20145.patch.31d1e7982157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20145#discussion_r87717658
X-GitHub-Login: ttuegel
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

@ericsagnes This change prevents environment variables from being set in multiple modules. That prevents, e.g. `LD_LIBRARY_PATH` being set for OpenGL and SANE simultaneously.

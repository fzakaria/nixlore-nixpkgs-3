From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Tue, 17 Sep 2019 12:15:26 +0000
Message-ID: <68492.rc325132239@nixpkgs.nixlore.dev>
In-Reply-To: <68492.patch.866cc3e79236@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev> <68492.patch.866cc3e79236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#discussion_r325132239
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
> @@ -18,25 +23,76 @@ in
> [...]
>        type = with types; attrsOf (either str (listOf str));
>        apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else v);
>      };
> 
> +    environment.profileRelativeSessionVariables = mkOption {
> +      type = types.attrsOf (types.listOf types.str);
> +      example = { PATH = [ "/bin" ]; MANPATH = [ "/man" "/share/man" ]; };
> +      description = ''

It would be great to have some guidance about when to use this versus `environment.profileRelativeEnvVars` (likewise `sessionVariables` vs `environment.variables`). I'm not sure where that should live, though.

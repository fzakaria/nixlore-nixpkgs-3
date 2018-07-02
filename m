From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hadoop: add hadoop module (hdfs, yarn)
Date: Mon, 02 Jul 2018 16:11:41 +0000
Message-ID: <41381.rc199548477@nixpkgs.nixlore.dev>
In-Reply-To: <41381.patch.0c10b2baa6bf@nixpkgs.nixlore.dev>
References: <41381@nixpkgs.nixlore.dev> <41381.patch.0c10b2baa6bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41381#discussion_r199548477
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/default.nix b/nixos/modules/services/cluster/hadoop/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +
> +  config = mkMerge [
> +    (mkIf (builtins.hasAttr "yarn" config.users.extraUsers ||
> +           builtins.hasAttr "hdfs" config.users.extraUsers ) {

@aespinosa: How come this is still using `extraUsers`/`extraGroups`? Do we have some outdated documentation somewhere we need to fix?

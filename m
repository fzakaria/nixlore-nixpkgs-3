From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Tue, 29 May 2018 17:16:14 +0000
Message-ID: <33673.rc191504702@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.22ef965da38c@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.22ef965da38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r191504702
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/kernel-options.nix b/nixos/modules/services/development/jupyter/kernel-options.nix
> @@ -0,0 +1,60 @@
> [...]
> +        Name that will be shown to the user.
> +      '';
> +    };
> +
> +    argv = mkOption {
> +      type = types.listOf types.str;
> +      example = [
> +        "{customEnv}/bin/python"

${customEnv.interpreter}

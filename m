From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Thu, 30 Jan 2020 01:19:02 +0000
Message-ID: <78798.rc372717382@nixpkgs.nixlore.dev>
In-Reply-To: <78798.patch.052e19b32f90@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev> <78798.patch.052e19b32f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#discussion_r372717382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lsb.nix b/nixos/modules/config/lsb.nix
> @@ -0,0 +1,128 @@
> [...]
> +      paths = map lib.getLib (libsFromPkgs pkgs);
> +      extraOutputsToInstall = ["lib"];
> +      pathsToLink = ["/lib"];
> +      ignoreCollisions = true;
> +    };
> +  in lib.mkIf config.environment.lsb.enable ({
> +    environment.sessionVariables.LD_LIBRARY_PATH =
> +      "${base-libs64}/lib${lib.optionalString config.environment.lsb.support32Bit ":${base-libs32}/lib"}";

Should not this be a list so that it can be extended?

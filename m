From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Thu, 07 Mar 2019 21:33:27 +0000
Message-ID: <56227.rc263577251@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r263577251
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -0,0 +1,250 @@
> [...]
> +    doCheckByDefault = mkMassRebuild {
> +      feature = "run <literal>checkPhase</literal> by default";
> +    };
> +
> +    /* callPackage scope */
> +
> +    extraScope = mkOption {
> +      type = types.attrs;

should be function type, similar to `packageOverrides`.
The example below doesn't work...

... which leads us to https://github.com/NixOS/nixpkgs/pull/44601 and added controversies. However here we require `types.attrSelector`

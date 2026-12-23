From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastrpc: init at 1.0.10
Date: Wed, 23 Dec 2026 11:32:03 +0000
Message-ID: <595228.rc5031845105@nixpkgs.nixlore.dev>
In-Reply-To: <595228.patch.f2c69d70c5e2@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.patch.f2c69d70c5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5031845105
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223113203.4SNGMFl3IhgO-xH4mxH9AmCVwu-qRNs08A4n9U4dRPM@z>

> diff --git a/nixos/modules/services/hardware/fastrpc.nix b/nixos/modules/services/hardware/fastrpc.nix
> @@ -0,0 +1,244 @@
> [...]
> +    extraDspPackages = lib.mkOption {
> +      type = lib.types.addCheck (lib.types.attrsOf (lib.types.listOf lib.types.package)) (
> +        packages: lib.all (domain: builtins.match "[a-z][a-z0-9]*" domain != null) (lib.attrNames packages)
> +      );
> +      default = { };
> +      apply = lib.mapAttrs (_: lib.unique);
> +      example = lib.literalExpression ''
> +        { cdsp = [ (pkgs.callPackage ./video-dsp.nix { }) ]; }

same here about socPackage, probably this will require posting a question on nixos discourse

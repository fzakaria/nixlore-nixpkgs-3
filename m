From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Fri, 22 May 2020 03:22:11 +0000
Message-ID: <85827.rc429023062@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc429009329@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc429009329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r429023062
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholved/mk-resholved-derivation.nix b/pkgs/development/misc/resholved/mk-resholved-derivation.nix
> @@ -0,0 +1,23 @@
> [...]
> +let
> +  inherit stdenv;
> +  self = (stdenv.mkDerivation ((removeAttrs attrs [ "script" "inputs" "allow" ])
> +    // {
> +      inherit pname version src;
> +      buildInputs = [ resholved ];
> +      # tentatively disabled because gc probably knows things I don't :)
> +      # propagatedBuildInputs = inputs;

I would err on the side of not propagating whenever it isn't required to make the software work. Explicit environment specification is a great thing, and propagation is a hack that should be avoided whenever possible; in an ideal world we wouldn't need it at all. (I can imagine cases where you'd want to deploy dotfiles from git without wanting to do actual commits and repository manipulation on that machine, for instance, though I admit this specific example isn't hugely convincing.)

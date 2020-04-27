From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.stylish-haskell: fix broken dependencies
Date: Mon, 27 Apr 2020 06:22:32 +0000
Message-ID: <85656.rc415541216@nixpkgs.nixlore.dev>
In-Reply-To: <85656.rc412071482@nixpkgs.nixlore.dev>
References: <85656@nixpkgs.nixlore.dev> <85656.rc412071482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85656#discussion_r415541216
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1421,6 +1421,16 @@ self: super: {
> [...]
>  
> +  # HsYAML-aeson depends on a more modern version of HsYAML than the one
> +  # available in stackage's LTS 14.23
> +  HsYAML-aeson = unmarkBroken (super.HsYAML-aeson.override {
> +    HsYAML = self.HsYAML_0_2_1_0;
> +  });
> +
> +  stylish-haskell = (unmarkBroken super.stylish-haskell).override {

Ok, done then.

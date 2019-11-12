From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotenv: fix broken package
Date: Tue, 12 Nov 2019 13:22:10 +0000
Message-ID: <73256.rc345200527@nixpkgs.nixlore.dev>
In-Reply-To: <73256.patch.3376721a0feb@nixpkgs.nixlore.dev>
References: <73256@nixpkgs.nixlore.dev> <73256.patch.3376721a0feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73256#discussion_r345200527
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -624,5 +624,7 @@ self: super: builtins.intersectAttrs super {
>    # need it during the build itself, too.
>    cairo = addBuildTool super.cairo self.buildHaskellPackages.gtk2hs-buildtools;
>    pango = disableHardening (addBuildTool super.pango self.buildHaskellPackages.gtk2hs-buildtools) ["fortify"];
> -
> +  
> +  # Tests fails because of missing test file
> +  dotenv = dontCheck super.dotenv;

@cptrodolfox This looks good except for one thing: This override should actually be in the configuration-common.nix file.

Once you move it there I will go ahead and merge it in!

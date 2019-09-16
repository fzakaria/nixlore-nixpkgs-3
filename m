From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 21:00:53 +0000
Message-ID: <68935.rc324883538@nixpkgs.nixlore.dev>
In-Reply-To: <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324883538
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -159,14 +146,28 @@ self: super: {
> [...]
>      sha256 = "0a3159rnaw6shjzdm46799crd4pxh33s23qy51xa7z6nv5q8wsb5";
>    });
>    tls = self.tls_1_5_1;
> +  vault = dontHaddock super.vault;
> +
> +  # The test suite does not know how to find the 'alex' binary.
> +  alex = overrideCabal (overrideSrc super.alex {
> +    src = pkgs.fetchFromGitHub {

@luc-tielen Could you link to your comment https://github.com/simonmar/alex/issues/140 here so that we know to stop getting `alex` from github when a new release is made?

(You can ignore this comment if you [use a patch](https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324888857) from upstream instead.)

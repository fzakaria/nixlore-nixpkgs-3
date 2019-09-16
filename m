From: "luc-tielen" <luc-tielen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 21:13:10 +0000
Message-ID: <68935.rc324888448@nixpkgs.nixlore.dev>
In-Reply-To: <68935.rc324883538@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.rc324883538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324888448
X-GitHub-Login: luc-tielen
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

Yes will do, but overrideSrc and overrideCabal are not working well together.. says it can't find alex executable again now. I will fix that tomorrow (and add the comment)

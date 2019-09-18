From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages: unbreak amazonka
Date: Wed, 18 Sep 2019 08:19:51 +0000
Message-ID: <68944.rc325541658@nixpkgs.nixlore.dev>
In-Reply-To: <68944.rc325467306@nixpkgs.nixlore.dev>
References: <68944@nixpkgs.nixlore.dev> <68944.rc325467306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68944#discussion_r325541658
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1228,4 +1228,10 @@ self: super: {
>      '';
>    });
>  
> +  # https://github.com/brendanhay/amazonka/commit/657b70d174fe5cb61e56cb8b9c5e57f1ec216f2b
> +  amazonka = appendPatch super.amazonka ./patches/amazonka-Allow-http-client-0.6.patch;

I see. Though in this case there is a single [commit patch](https://github.com/brendanhay/amazonka/commit/657b70d174fe5cb61e56cb8b9c5e57f1ec216f2b.patch) that need to be split to apply to each package. Is there a precedent in nixpkgs of a similar situation?

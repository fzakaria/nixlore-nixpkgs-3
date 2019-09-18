From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages: unbreak amazonka
Date: Wed, 18 Sep 2019 08:49:42 +0000
Message-ID: <68944.rc325554857@nixpkgs.nixlore.dev>
In-Reply-To: <68944.rc325467306@nixpkgs.nixlore.dev>
References: <68944@nixpkgs.nixlore.dev> <68944.rc325467306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68944#discussion_r325554857
X-GitHub-Login: cdepillabout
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

@jbgi Ah, I see.  I don't know what to do in that situation.  I'd say it looks fine as-is.

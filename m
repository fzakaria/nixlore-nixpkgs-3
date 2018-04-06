From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazonka: fix build after hackage update
Date: Fri, 06 Apr 2018 07:35:05 +0000
Message-ID: <38496.rc179680127@nixpkgs.nixlore.dev>
In-Reply-To: <38496.patch.8ea70531de39@nixpkgs.nixlore.dev>
References: <38496@nixpkgs.nixlore.dev> <38496.patch.8ea70531de39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38496#discussion_r179680127
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1009,3 +1009,20 @@ self: super: {
> [...]
> +    http-conduit = self.http-conduit_2_2_4;
> +  };
> +  amazonka-core = super.amazonka-core.overrideScope amazonkaOverrides;
> +  amazonka = super.amazonka.overrideScope amazonkaOverrides;
> +  amazonka-test = super.amazonka-test.overrideScope amazonkaOverrides;
> +in {
> +  inherit amazonka amazonka-core amazonka-test;
> +})

Nit: trailing newline

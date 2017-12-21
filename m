From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Thu, 21 Dec 2017 20:14:11 +0000
Message-ID: <32947.rc158368555@nixpkgs.nixlore.dev>
In-Reply-To: <32947.rc158367237@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev> <32947.rc158367237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#discussion_r158368555
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
> @@ -71,4 +71,12 @@ self: super: {
>    # https://github.com/aristidb/aws/issues/238
>    aws = doJailbreak super.aws;
>  
> +  # There's no 8.2 testsuite
> +  ghc-exactprint = dontCheck super.ghc-exactprint;
> +
> +  # Missing FlexibleContexts in test suite

I'll open a ticket, thanks.

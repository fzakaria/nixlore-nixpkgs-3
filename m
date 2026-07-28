From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Tue, 28 Jul 2026 20:52:25 +0000
Message-ID: <546701.rc3669098743@nixpkgs.nixlore.dev>
In-Reply-To: <546701.patch.1bb2cd181d8a@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev> <546701.patch.1bb2cd181d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#discussion_r3669098743
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260728205225.VM3V7SV8CIrNAEUyk3DShva0GTwO-XGaPzFLLAUe0YQ@z>

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -43,16 +43,28 @@ let
>      ;
>  
>    isCross = stdenv.buildPlatform != stdenv.hostPlatform;
> +  inherit (stdenv.hostPlatform)

I'm not sure about inheriting from hostPlatform either. I think it has value to be explicit everywhere to really understand what you're actually looking at.

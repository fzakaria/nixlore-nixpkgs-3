From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix build compiling with ghc 8.4.4
Date: Wed, 06 Mar 2019 21:40:33 +0000
Message-ID: <56162.rc263147595@nixpkgs.nixlore.dev>
In-Reply-To: <56162.rc262885926@nixpkgs.nixlore.dev>
References: <56162@nixpkgs.nixlore.dev> <56162.rc262885926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56162#discussion_r263147595
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -40,6 +40,10 @@ self: super: {
>    unix = null;
>    xhtml = null;
> 
> +  # Restricts aeson to <1.4
> +  # https://github.com/purescript/purescript/pull/3537
> +  purescript = doJailbreak super.purescript;

IIRC it won't build due to `MonadFail` errors.

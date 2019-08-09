From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: 0.8.1 -> 0.8.2
Date: Fri, 09 Aug 2019 06:44:19 +0000
Message-ID: <66364.rc312347372@nixpkgs.nixlore.dev>
In-Reply-To: <66364.patch.4865c8c187b6@nixpkgs.nixlore.dev>
References: <66364@nixpkgs.nixlore.dev> <66364.patch.4865c8c187b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66364#discussion_r312347372
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-format.nix b/pkgs/development/compilers/elm/packages/elm-format.nix
> @@ -1,24 +1,28 @@
> [...]
> +    module Build_elm_format where
> +
> +    gitDescribe :: String
> +    gitDescribe = "0.8.2"
> +    EOHS
>    '';
> -  isLibrary = true;
> +  isLibrary = false;

The nix file that includes this one uses `justStaticExecutables` (I think because building just the library used to fail on MacOS?), so it was suggested that the library shouldn't be exposed.  I think this is the appropriate change?

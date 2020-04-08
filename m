From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Wed, 08 Apr 2020 16:26:26 +0000
Message-ID: <83321.rc405653339@nixpkgs.nixlore.dev>
In-Reply-To: <83321.rc397652024@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.rc397652024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r405653339
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -157,6 +157,19 @@ let
>    ] ++ checkInputs;
>  
>    postFixup = lib.optionalString (!dontWrapPythonPrograms) ''
> +    # Propagate wrapper arguments up to the python

Ok, I moved the shell code to a dedicated hook. I tested again with matplotlib and it seems good. I used a clone of `buildPythonPackage` to avoid a mass rebuild, so I haven't tested much else.

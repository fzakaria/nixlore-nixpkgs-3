From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Wed, 25 Mar 2020 10:08:05 +0000
Message-ID: <83321.rc397737286@nixpkgs.nixlore.dev>
In-Reply-To: <83321.rc397652024@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.rc397652024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r397737286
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

If the various hook were to export their arguments in a common array, be it `makeWrapperArgs` or something else it would be great.

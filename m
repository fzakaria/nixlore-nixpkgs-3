From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Wed, 25 Mar 2020 07:29:20 +0000
Message-ID: <83321.rc397652024@nixpkgs.nixlore.dev>
In-Reply-To: <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r397652024
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -157,6 +157,19 @@ let
>    ] ++ checkInputs;
>  
>    postFixup = lib.optionalString (!dontWrapPythonPrograms) ''
> +    # Propagate wrapper arguments up to the python

In `mk-python-derivation` a hook needs to do this; the function itself should remain small.

@worldofpeace @jtojnar any common approach that can be taken here? I want declarative wrappers in JSON with structured attributes, but we're not there. Let's discuss this in the main thread.

From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow skipping the use of the PYTHONNOUSERSITE variable
Date: Fri, 15 Feb 2019 08:46:07 +0000
Message-ID: <51641.rc257146402@nixpkgs.nixlore.dev>
In-Reply-To: <51641.rc257126009@nixpkgs.nixlore.dev>
References: <51641@nixpkgs.nixlore.dev> <51641.rc257126009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51641#discussion_r257146402
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -88,6 +91,7 @@ toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attrs [
>    installCheckInputs = checkInputs;
>  
>    postFixup = lib.optionalString (!dontWrapPythonPrograms) ''
> +    ${if skipNoUserSite then "export SKIPNOUSERSITE=1" else ""}

Sorry not 100% sure I understand what you mean by "passed on" -- I guess if you pass something like a list or string to `buildInputs` it ends up available as an environment variable? I'm just going to try to mimic the `pythonPath` argument in this file.

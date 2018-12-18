From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 18 Dec 2018 16:48:03 +0000
Message-ID: <44086.rc242616755@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r242616755
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +## WSGI with gunicorn
> +# Use a shell script like this:
> +# source ${paperless}/share/paperless/setup-env.sh
> +# PYTHONPATH=$paperlessSrc gunicorn paperless.wsgi
> +
> +with lib;
> +let
> +  paperless = stdenv.mkDerivation rec {

Can't we use `buildPythonApplication` here? This would allow us to specify `checkInputs` etc.
Of course, you'd have to override most of the phases.
I don't like that stuff like `pytest` is in the `pythonEnv` and hence not only available during the tests.

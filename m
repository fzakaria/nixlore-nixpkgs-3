From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 24 Dec 2018 13:41:46 +0000
Message-ID: <44086.rc243829523@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc242616755@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc242616755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r243829523
X-GitHub-Login: erikarvstedt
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

I've separated the runtime and check inputs. 
The current use of `stdenv.mkDerivation` seems simpler to me than using `buildPythonApplication` (with `format = "other"`), so I haven't changed that.

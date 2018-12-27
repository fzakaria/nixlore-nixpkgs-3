From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 27 Dec 2018 15:03:26 +0000
Message-ID: <44086.rc244169033@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244169033
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +# paperless.withConfig is a convenience function to setup a
> +# configured Paperless instance. (See ./withConfig.nix)
> +
> +# For WSGI with gunicorn, use a shell script like this:
> +#   source ${paperless}/share/paperless/setup-env.sh
> +#   PYTHONPATH=$paperlessSrc gunicorn paperless.wsgi
> +
> +with lib;

I don't think we need this in more than one place. Please get rid of `with` and use `lib` explicily.

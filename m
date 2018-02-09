From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dateparser: 0.6.0 -> 0.7.0
Date: Fri, 09 Feb 2018 18:40:33 +0000
Message-ID: <34768.rc167311426@nixpkgs.nixlore.dev>
In-Reply-To: <34768.rc167310979@nixpkgs.nixlore.dev>
References: <34768@nixpkgs.nixlore.dev> <34768.rc167310979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34768#discussion_r167311426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
> @@ -1,47 +1,41 @@
> [...]
>  
> -  propagatedBuildInputs = [ six jdatetime pyyaml dateutil
> -            umalqurra pytz tzlocal regex ruamel_yaml ];
> +  propagatedBuildInputs = [
> +    # install_requires
> +    dateutil pytz regex tzlocal
> +    # extra_requires
> +    (if isPy3k then null else umalqurra)

I had that in the first place, but I want to somehow make clear it is an extra requirement.

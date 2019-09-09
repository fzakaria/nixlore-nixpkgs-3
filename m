From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 09:40:31 +0000
Message-ID: <53416.rc322150678@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r285378231@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r285378231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r322150678
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-auth-ldap/default.nix b/pkgs/development/python-modules/django-auth-ldap/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ ldap django_2_2 ]; 
> +  checkInputs = [ mock ]; 
> +
> +  # django.core.exceptions.AppRegistryNotReady: Apps aren't loaded yet
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Django LDAP authentication backend";

```suggestion
    description = "Django authentication backend that authenticates against an LDAP service";
```

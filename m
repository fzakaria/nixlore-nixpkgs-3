From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 09:48:02 +0000
Message-ID: <53416.rc322154018@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r285378231@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r285378231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r322154018
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-auth-ldap/default.nix b/pkgs/development/python-modules/django-auth-ldap/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Django LDAP authentication backend";
> +    homepage = https://github.com/django-auth-ldap/django-auth-ldap;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ mmai ];
> +    broken = stdenv.isDarwin;

does this even support darwin? If it doesn't it would make more sense to set platforms
```suggestion
    platforms = platforms.linux
```

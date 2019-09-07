From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sat, 07 Sep 2019 19:36:26 +0000
Message-ID: <53416.rc321981014@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc321970245@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc321970245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r321981014
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-auth-ldap/default.nix b/pkgs/development/python-modules/django-auth-ldap/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Django LDAP authentication backend";
> +    homepage = https://github.com/django-auth-ldap/django-auth-ldap;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ mmai ];
> +    broken = stdenv.isDarwin;
> +    platforms = platforms.unix;

removed the `plateforms = platforms.unix` line

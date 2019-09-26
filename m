From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 26 Sep 2019 00:38:06 +0000
Message-ID: <53416.rc328394210@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r293432647@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r293432647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r328394210
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/channels-redis/default.nix b/pkgs/development/python-modules/channels-redis/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i "s/msgpack~=0.6.0/msgpack/" setup.py
> +    sed -i "s/aioredis~=1.0/aioredis/" setup.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://github.com/django/channels_redis/;

https

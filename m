From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Wed, 01 Aug 2018 09:08:24 +0000
Message-ID: <44276.rc206806177@nixpkgs.nixlore.dev>
In-Reply-To: <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev> <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#discussion_r206806177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  propagatedBuildInputs = [
> +    django django_tagging whisper pycairo cairocffi
> +    ldap memcached pytz urllib3 scandir
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/run-graphite-devel-server.py \
> +      --prefix PATH : ${which}/bin

You can use `makeWrapperArgs` instead.

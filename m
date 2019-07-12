From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickjs: init at 2019-07-09
Date: Fri, 12 Jul 2019 14:24:16 +0000
Message-ID: <64668.rc303005144@nixpkgs.nixlore.dev>
In-Reply-To: <64668.patch.9d262546dd10@nixpkgs.nixlore.dev>
References: <64668@nixpkgs.nixlore.dev> <64668.patch.9d262546dd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64668#discussion_r303005144
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/quickjs/default.nix b/pkgs/development/interpreters/quickjs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "0r6mgh0m85c11y8ah5iphzpw518br0hi36f92mgdg2iivpciq31m";
> +  };
> +
> +  configurePhase = ''
> +    sed -e "s/^CONFIG_M32=y/#&/" -i Makefile
> +  '';
> +
> +  buildPhase = ''

Both `buildPhase` and `installPhase` can be replaced with `makeFlags = [ "prefix=$(out)" ];`

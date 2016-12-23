From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: init at 0.20.3
Date: Fri, 23 Dec 2016 20:51:23 +0000
Message-ID: <21339.rc93801203@nixpkgs.nixlore.dev>
In-Reply-To: <21339.rc93801026@nixpkgs.nixlore.dev>
References: <21339@nixpkgs.nixlore.dev> <21339.rc93801026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21339#discussion_r93801203
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    boehmgc libatomic_ops pcre libevent
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    libiconv
> +  ]);
> +
> +  unpackPhase = ''
> +    tar zxf ${src}
> +    tar zxf ${prebuiltBinary}

ok. I understand they bootstrap the compiler by using a previous version of the compiler.

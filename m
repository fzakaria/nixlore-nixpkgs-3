From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumsi: Init at unstable-2018-12-12
Date: Sat, 13 Jul 2019 10:51:31 +0000
Message-ID: <55532.rc303201086@nixpkgs.nixlore.dev>
In-Reply-To: <55532.patch.1808b1eb67b0@nixpkgs.nixlore.dev>
References: <55532@nixpkgs.nixlore.dev> <55532.patch.1808b1eb67b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55532#discussion_r303201086
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mumlib/default.nix b/pkgs/development/libraries/mumlib/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ boost openssl libopus protobuf log4cpp ];
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  installPhase = ''
> +    install -Dm555 libmumlib.so $out/lib/libmumlib.so
> +    cp -a ../include $out
> +  '';
> +
> +  meta = {

`maintainers`

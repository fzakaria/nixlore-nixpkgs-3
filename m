From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmid: init at 0.6.8
Date: Thu, 19 Sep 2019 10:58:53 +0000
Message-ID: <69084.rc326113155@nixpkgs.nixlore.dev>
In-Reply-To: <69084.patch.fe740624a775@nixpkgs.nixlore.dev>
References: <69084@nixpkgs.nixlore.dev> <69084.patch.fe740624a775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69084#discussion_r326113155
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/osmid/default.nix b/pkgs/applications/audio/osmid/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ cmake alsaLib libX11 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp {m2o,o2m} $out/bin/
> +  '';
> +
> +  meta = {

It would be nice if you could use `with stdenv.lib;` here and save the copy/paste below.

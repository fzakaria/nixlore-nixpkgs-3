From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 24 Aug 2019 10:47:55 +0000
Message-ID: <67243.rc317353624@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r317353624
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dynomite/default.nix b/pkgs/servers/dynomite/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  buildInputs = [ autoreconfHook git libressl ];
> +
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wformat"
> +  ];
> +
> +  meta = with stdenv.lib; {

Please include `platforms` as well.

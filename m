From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] traefik: init at 1.3.8
Date: Tue, 19 Sep 2017 01:40:48 +0000
Message-ID: <29243.rc139580454@nixpkgs.nixlore.dev>
In-Reply-To: <29243.patch.ad2004afd37f@nixpkgs.nixlore.dev>
References: <29243@nixpkgs.nixlore.dev> <29243.patch.ad2004afd37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29243#discussion_r139580454
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +  mkdir -p $bin/bin
> +  cp ./dist/traefik $bin/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://traefik.io;
> +    description = "Træfik, a modern reverse proxy";

The description should not start with the package name, so just "A modern reverse proxy" is good.

From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bspwm-unstable: init at 2016-09-30
Date: Sat, 08 Oct 2016 13:15:10 +0000
Message-ID: <19347.rc82502361@nixpkgs.nixlore.dev>
In-Reply-To: <19347@nixpkgs.nixlore.dev>
References: <19347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19347#discussion_r82502361
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/bspwm/git.nix b/pkgs/applications/window-managers/bspwm/git.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installPhase = ''
> +    make PREFIX=$out install
> +  '';
> +
> +  meta = {
> +    description = "A tiling window manager based on binary space partitioning (git version)";
> +    homepage = http://github.com/baskerville/bspwm;

I would use `inherit (src.meta) homepage`; and I would generally use HTTPS over HTTP.

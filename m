From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Tue, 02 Oct 2018 20:47:44 +0000
Message-ID: <47381.rc222106088@nixpkgs.nixlore.dev>
In-Reply-To: <47381.patch.af08956950a3@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev> <47381.patch.af08956950a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#discussion_r222106088
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boohu/default.nix b/pkgs/games/boohu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  name = if ansiTag then "boohu-ansi-${version}" else "boohu-${version}";
> +  version = "0.10.0";
> +
> +  goPackagePath = "git.tuxfamily.org/boohu/boohu.git";
> +  
> +  src = fetchurl {
> +    url = "https://download.tuxfamily.org/boohu/downloads/boohu-0.10.0.tar.gz";

can you replace `0.10.0` with `${version}`?

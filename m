From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Fri, 16 Jun 2017 19:08:53 +0000
Message-ID: <26073.rc122513200@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc122308405@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc122308405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122513200
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/piwik/default.nix b/pkgs/servers/web-apps/piwik/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "3.0.4";
> +
> +  src = fetchurl {
> +    url = "https://builds.piwik.org/${name}.tar.gz";
> +    sha512 = "2i0vydr073ynv7wcn078zxhvywdv85c648hympkzicdd746g995878py9006m96iwkmk4q664wn3f8jnfqsl1jd9f26alz1nssizbn9";
> +  };
> +
> +  phases = [ "unpackPhase" "patchPhase" "installPhase" ];

Could just throw this out completely, did learn that all default phases don't do anything like the buildPhase doesn't do anything if there is no Makefile.

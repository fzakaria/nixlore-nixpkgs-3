From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 03:07:06 +0000
Message-ID: <75620.rc357893202@nixpkgs.nixlore.dev>
In-Reply-To: <75620.r332192469@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.r332192469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357893202
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +   homepage = "https://redwax.eu";
> +   license = licenses.asl20;
> +   platforms = platforms.unix;
> +   maintainers = with maintainers; [ dirkx ];
> + };
> +
> + src = fetchurl {
> +   url = "${baseurl}${name}-${meta.version}${suffix}";

As mentioned above it seems best to set this to `url = "https://redwax.eu/dist/rs/${pname}-${version}.tar.gz";` for this PR.

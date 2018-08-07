From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-theme-feedly: Init at 1.4.0
Date: Tue, 07 Aug 2018 21:01:36 +0000
Message-ID: <44634.rc208384011@nixpkgs.nixlore.dev>
In-Reply-To: <44634.patch.bc3afa0dd8bb@nixpkgs.nixlore.dev>
References: <44634@nixpkgs.nixlore.dev> <44634.patch.bc3afa0dd8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44634#discussion_r208384011
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/theme-feedly/default.nix b/pkgs/servers/tt-rss/theme-feedly/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "levito";
> +    repo = "tt-rss-feedly-theme";
> +    rev = "v${version}";
> +    sha256 = "1n5vci84l0wxsd2k90m2x3j8d7y9kz5fqc6fk6y7r568p1cakg9b";
> +  };
> +
> +  installPhase = ''

You could add `dontBuild = true` to skip the build phase.

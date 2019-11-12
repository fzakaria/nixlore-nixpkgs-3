From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Tue, 12 Nov 2019 02:41:03 +0000
Message-ID: <70840.rc344995254@nixpkgs.nixlore.dev>
In-Reply-To: <70840.rc344992370@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.rc344992370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r344995254
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "gusutabopb";
> +    repo = "aioinflux";
> +    rev = "v${version}";
> +    sha256 = "0cvzkd05i8bzh76m75s7na2gb0kh5msyyz60ajxpj2by9x6qkxmc";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp pytz ciso8601 ]
> +    ++ lib.optional pandasSupport pandas;

Pandas is one of the killer features of the package, so I'll remove the condition.

Does the double-add happen when one package has pandasSupport, while the other overrides/disables it? Differing buildInputs would mean differing hashes, so different install paths. I can see how that would be non-trivial to solve.

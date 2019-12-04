From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Wed, 04 Dec 2019 22:24:22 +0000
Message-ID: <70840.rc354016484@nixpkgs.nixlore.dev>
In-Reply-To: <70840.rc345344502@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.rc345344502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r354016484
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0cvzkd05i8bzh76m75s7na2gb0kh5msyyz60ajxpj2by9x6qkxmc";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp pytz ciso8601 pandas ];
> +
> +  # Tests require local networking so won't run in the sandbox
> +  doCheck = false;

Yes, I agree. I've looked upstream but haven't found any suitable test filters yet. I might contribute a few tests so we can verify the package requirements are right.

I understand @FRidh isn't in a hurry to merge any python packages until we solve the scalability problem. So this isn't a super high priority for me, but I am still interested in getting it merged at some point. 

Just letting you know I haven't jumped ship!

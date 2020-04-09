From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 22:21:34 +0000
Message-ID: <84793.rc406509732@nixpkgs.nixlore.dev>
In-Reply-To: <84793.rc406351563@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.rc406351563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406509732
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsenter/default.nix b/pkgs/development/python-modules/nsenter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  ] ++ lib.optional (pythonOlder "3.4") [
> +    pathlib
> +  ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jr5592pshzn0ck75xb4f8dmcya8vb7x8byp9j7991fy0g5ihsl7";
> +  };

Thanks, implemented for all new packages.

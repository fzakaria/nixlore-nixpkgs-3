From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python3 Packages - digi-xbee and srp
Date: Mon, 10 Feb 2020 07:41:57 +0000
Message-ID: <79688.rc376903521@nixpkgs.nixlore.dev>
In-Reply-To: <79688.patch.f839c63392cd@nixpkgs.nixlore.dev>
References: <79688@nixpkgs.nixlore.dev> <79688.patch.f839c63392cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79688#discussion_r376903521
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digi-xbee/default.nix b/pkgs/development/python-modules/digi-xbee/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "2ed798faee0853bf7ae9ca5aa4bdcbab496e3c2d56c9f0719a8e3e0d13270891";
> +  };
> +
> +  propagatedBuildInputs = [ pyserial srp ];
> +
> +  # Package doesn't distribute tests.
> +  doCheck = false;

Looks like they do releases on github, would prefer to have unit tests from github over not having them at all.

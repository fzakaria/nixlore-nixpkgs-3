From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vowpalwabbit: init at 8.3.2
Date: Wed, 15 Feb 2017 17:13:14 +0000
Message-ID: <22838.rc101330372@nixpkgs.nixlore.dev>
In-Reply-To: <22838.patch.dab6d715653e@nixpkgs.nixlore.dev>
References: <22838@nixpkgs.nixlore.dev> <22838.patch.dab6d715653e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22838#discussion_r101330372
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vowpalwabbit/default.nix b/pkgs/development/python-modules/vowpalwabbit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    name = "vowpalwabbit-${version}";
> +    version = "8.3.2";
> +
> +    src = fetchurl{
> +      url = "mirror://pypi/v/vowpalwabbit/${name}.tar.gz";
> +      sha256 = "0qm8rlrs2gfgamqnpx4lapxakpzgh0yh3kp1lbd7lhb0r748m3k7";
> +    };
> +    doCheck = false; # uses tox which tries to download stuff

can't we use the command that is used in the tox file?

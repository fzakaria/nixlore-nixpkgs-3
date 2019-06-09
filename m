From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strategies: init at 0.2.3
Date: Sun, 09 Jun 2019 22:37:11 +0000
Message-ID: <62627.rc291853097@nixpkgs.nixlore.dev>
In-Reply-To: <62627.rc289979981@nixpkgs.nixlore.dev>
References: <62627@nixpkgs.nixlore.dev> <62627.rc289979981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62627#discussion_r291853097
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/strategies/default.nix b/pkgs/development/python-modules/strategies/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "02i4ydrs9k61p8iv2vl2akks8p9gc88rw8031wlwb1zqsyjmb328";
> +  };
> +
> +  propagatedBuildInputs = [ multipledispatch toolz ];
> +  checkInputs = [ pytest ];
> +
> +  meta = {

It's just a syntactical difference and a lot of packages skip the `with stdenv.lib` part. Resolving this for now as it's just a question of style.

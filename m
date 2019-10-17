From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Thu, 17 Oct 2019 11:48:19 +0000
Message-ID: <71244.rc335957696@nixpkgs.nixlore.dev>
In-Reply-To: <71244.rc335911573@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev> <71244.rc335911573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#discussion_r335957696
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesa/default.nix b/pkgs/development/python-modules/mesa/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "mesa";
> +    owner = "projectmesa";
> +    rev = "v${version}";
> +    sha256 = "0d8c636zhswxd91ldlmdxxlyym2fj3bk1iqmpc1jp3hg7vvc7w03";
> +  };
> +
> +  checkInputs = [ pytest ];

I think it might have something to do with having tests in the `tests` directory as well as in the `examples` directory?

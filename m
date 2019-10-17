From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Thu, 17 Oct 2019 05:08:37 +0000
Message-ID: <71244.rc335811402@nixpkgs.nixlore.dev>
In-Reply-To: <71244.rc335765439@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev> <71244.rc335765439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#discussion_r335811402
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesa/default.nix b/pkgs/development/python-modules/mesa/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0d8c636zhswxd91ldlmdxxlyym2fj3bk1iqmpc1jp3hg7vvc7w03";
> +  };
> +
> +  # According to their docs, this library is for Python 3+.
> +  disabled = isPy27;
> +
> +  propagatedBuildInputs = [ cookiecutter networkx pandas tornado tqdm ];
> +

Yes, of course. Thank you for your time. I just did, but as of now, one of the tests fails. I think it has something to do with it being run by Nix because it tests whether a directory is correctly created by some procedure; for that it uses 'click.testing'’s `runner.isolated_filesystem` (which is used to run code in a new temporary folder). However, the test does not find the created directory afterwards. Perhaps you can give me a hint?

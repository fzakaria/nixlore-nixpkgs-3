From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Thu, 17 Oct 2019 06:36:10 +0000
Message-ID: <71244.rc335829679@nixpkgs.nixlore.dev>
In-Reply-To: <71244.rc335765439@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev> <71244.rc335765439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#discussion_r335829679
X-GitHub-Login: jonringer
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

it is if it's something out of our control. Since nixpkgs builds in a sandbox environment, a lot of system changing things may fail. Which is fine. 

At the very least, we should be trying to enable as many tests as we can.

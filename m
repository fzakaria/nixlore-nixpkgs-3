From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 13:23:50 +0000
Message-ID: <77787.rc367413682@nixpkgs.nixlore.dev>
In-Reply-To: <77787.rc367253689@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev> <77787.rc367253689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#discussion_r367413682
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +    mixpanel'
> +  ];
> +
> +  # Tests are not shipped via PyPi, we'll work on it
> +  #   https://gitlab.com/fluidattacks/asserts/issues/869
> +  #
> +  # Manual testing has been conducted and it works fine
> +  doCheck = false;

yes, it's feasible, however there are two points:
- the majority of checks assume network connectivity (mainly to launch 20+ docker containers)
- for some reason I coudn't pass the 'setup phase' when installing from source code

I think i'll just ship the tests in PyPi to test at least the ones that can be tested without network connectivity

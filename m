From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 12:39:25 +0000
Message-ID: <48596.rc225909352@nixpkgs.nixlore.dev>
In-Reply-To: <48596.patch.d3657f676638@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev> <48596.patch.d3657f676638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#discussion_r225909352
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speedtest-cli/default.nix b/pkgs/development/python-modules/speedtest-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  # tests require working internet connection
> +  doCheck = false;
> +
> +  postInstall = ''
> +    rm $out/bin/speedtest-cli
> +    ln -s $out/bin/speedtest $out/bin/speedtest-cli

What's the advantage of having a symlink? The additional wrapper doesn't use up much space and I'd prefer following upstream closely as this e.g. facilitates auto-upgrades.

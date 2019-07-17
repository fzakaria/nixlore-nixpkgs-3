From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:08:34 +0000
Message-ID: <64989.rc304545473@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.8238ddfbf820@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.8238ddfbf820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304545473
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verboselogs/default.nix b/pkgs/development/python-modules/verboselogs/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "xolox";
> +    repo   = "python-verboselogs";
> +    rev    = version;
> +    sha256 = "10jzm8pkl49as4y2zyiidmfqqj5zmqg3p73jvx4lfxi0gmp1vhl5";
> +  };
> +
> +  # do not run checks, requires old version of astroid

if it's the same minor version, you can try just editing the version bounds. Often times people are over constraining about version bounds.

However, they require < astroid 1.3.2.....
either you can add a pinned version under the python-modules/verboselogs/ or....... since it's just a test dependency... skip the test.

In this case I'll lean on the side of just saying, "it's as safe as pip" without tests.

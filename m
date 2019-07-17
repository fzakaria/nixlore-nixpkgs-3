From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:43:24 +0000
Message-ID: <64989.rc304560010@nixpkgs.nixlore.dev>
In-Reply-To: <64989.rc304545473@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.rc304545473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304560010
X-GitHub-Login: eyJhb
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

They have changed how the package works, so the test will not run at all.

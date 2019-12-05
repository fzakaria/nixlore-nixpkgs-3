From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gertty: init at 1.6.0
Date: Thu, 05 Dec 2019 07:52:58 +0000
Message-ID: <74998.rc354151654@nixpkgs.nixlore.dev>
In-Reply-To: <74998.r327342880@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev> <74998.r327342880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998#discussion_r354151654
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gertty/default.nix b/pkgs/development/tools/gertty/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1pvpca59z5rcir7lz2yimwiqjvd8yhnwjskxna2bslyfwv996d8w";
> +  };
> +
> +  doCheck = true;

The logs show that `Ran 0 tests in 0.000s`. This might mean that the the package either doesn't contain any tests or that `python setup.py tests` of the project is not properly set up. in which case some python packages require manual definition of the  `installCheckPhase`. Could you verify which one is the case?

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 04 Dec 2019 21:36:25 +0000
Message-ID: <74091.rc353995925@nixpkgs.nixlore.dev>
In-Reply-To: <74091.r327167120@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.r327167120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r353995925
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/querystring_parser/default.nix b/pkgs/development/python-modules/querystring_parser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    six
> +  ];
> +
> +  checkPhase = "python querystring_parser/tests.py";
> +  # one test fails due to https://github.com/bernii/querystring-parser/issues/35

you just want to run unit tests, you shoudl be able to exclude integration tests

From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Thu, 05 Dec 2019 00:57:09 +0000
Message-ID: <74091.rc354063625@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc353995925@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc353995925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r354063625
X-GitHub-Login: tbenst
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

There are no integration tests, only unit tests:  https://github.com/bernii/querystring-parser/blob/master/querystring_parser/tests.py

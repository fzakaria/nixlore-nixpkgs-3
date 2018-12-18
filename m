From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add sepaxml & fints
Date: Tue, 18 Dec 2018 14:18:47 +0000
Message-ID: <52486.rc242553419@nixpkgs.nixlore.dev>
In-Reply-To: <52486.r186089197@nixpkgs.nixlore.dev>
References: <52486@nixpkgs.nixlore.dev> <52486.r186089197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52486#discussion_r242553419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ requests mt-940 sepaxml bleach ];
> +
> +  checkPhase = ''
> +    py.test
> +  '';
> +
> +  # Tests require extra dependencies

These should be specified in `checkInputs`.

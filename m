From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Mon, 23 Apr 2018 18:53:25 +0000
Message-ID: <30833.rc183501485@nixpkgs.nixlore.dev>
In-Reply-To: <30833.rc183282256@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.rc183282256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r183501485
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5097,6 +5097,26 @@ in {
> [...]
> +      src = pkgs.fetchurl {
> +        url = "mirror://pypi/k/keyrings.alt/keyrings.alt-${version}.tar.gz";
> +        sha256 = "5cb9b6cdb5ce5e8216533e342d3e1b418ddd210466834061966d7dc1a4736f2d";
> +      };
> +      propagatedBuildInputs = [ self.six ];
> +
> +      #
> +      doCheck = false;

In every case it was "I couldn't get the tests to run and pass." In no small part this is that Python isn't one of my working languages, and hunting down "how does this package run tests" is challenging.

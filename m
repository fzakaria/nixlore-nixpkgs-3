From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.subunit: fix build and add tests
Date: Mon, 30 Mar 2020 22:20:06 +0000
Message-ID: <83813.rc400529089@nixpkgs.nixlore.dev>
In-Reply-To: <83813.patch.c178d41b86aa@nixpkgs.nixlore.dev>
References: <83813@nixpkgs.nixlore.dev> <83813.patch.c178d41b86aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83813#discussion_r400529089
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
> @@ -1,22 +1,33 @@
> [...]
> -, pkgs
> +# pkgs dependencies
> +, cppunit
> +, pkg-config
> +, check
> +
> +# python dependencies
> +, subunit

`subunit` is a pkgs dependency.

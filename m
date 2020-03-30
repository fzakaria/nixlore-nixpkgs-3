From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.subunit: fix build and add tests
Date: Mon, 30 Mar 2020 22:23:11 +0000
Message-ID: <83813.rc400530325@nixpkgs.nixlore.dev>
In-Reply-To: <83813.rc400529089@nixpkgs.nixlore.dev>
References: <83813@nixpkgs.nixlore.dev> <83813.rc400529089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83813#discussion_r400530325
X-GitHub-Login: jonringer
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

Yea, looks when I was refactoring, some of my changes didnt occur. Thanks

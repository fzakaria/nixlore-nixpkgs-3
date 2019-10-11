From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Fri, 11 Oct 2019 17:29:52 +0000
Message-ID: <70982.rc334097217@nixpkgs.nixlore.dev>
In-Reply-To: <70982@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334097217
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/python3.nix b/pkgs/development/python-modules/pwntools/python3.nix
> @@ -0,0 +1,32 @@
> [...]
> +, capstone, paramiko, pip, psutil
> +, pyelftools, pyserial, dateutil
> +, requests, sortedcontainers, tox, unicorn
> +, intervaltree }:
> +
> +
> +buildPythonPackage rec {
> +  version = "dev3";

dev3 is essentially their "master", i would use the "unsable-YYYY-MM-DD" for version, and use the commit hash for the rev in src.

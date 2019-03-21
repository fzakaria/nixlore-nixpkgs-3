From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 1.8.1 -> 2.1.0
Date: Thu, 21 Mar 2019 03:34:41 +0000
Message-ID: <57988.rc267617804@nixpkgs.nixlore.dev>
In-Reply-To: <57988.patch.69f2787af9b2@nixpkgs.nixlore.dev>
References: <57988@nixpkgs.nixlore.dev> <57988.patch.69f2787af9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57988#discussion_r267617804
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -49,11 +49,11 @@ mapAliases ({
> [...]
> -  buildbot-pkg = pythonPackages.buildbot-pkg; # added 2018-10-11
> -  buildbot-ui = pythonPackages.buildbot-ui; # added 2018-10-11
> -  buildbot-worker = pythonPackages.buildbot-worker; # added 2018-10-11
> +  buildbot = python3Packages.buildbot; # added 2018-10-11
> +  buildbot-full = python3Packages.buildbot-full; # added 2018-10-11
> +  buildbot-pkg = python3Packages.buildbot-pkg; # added 2018-10-11
> +  buildbot-ui = python3Packages.buildbot-ui; # added 2018-10-11
> +  buildbot-worker = python3Packages.buildbot-worker; # added 2018-10-11

Since this breaks backward compatibility for python modules, this is a good chance to drop these aliases. The aliases that provide executables can be switched to use `toPythonApplication` [1] and go to all-packages.nix others should be dropped.
[1] https://nixos.org/nixpkgs/manual/#topythonapplication-function

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Thu, 11 Oct 2018 21:55:16 +0000
Message-ID: <45890.rc224616516@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r224616516
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8128,21 +8128,6 @@ with pkgs;
> [...]
> -    inherit (python2Packages) buildPythonPackage fetchPypi setuptools;
> -  };
> -  buildbot-plugins = callPackages ../development/tools/build-managers/buildbot/plugins.nix {
> -    pythonPackages = python2Packages;
> -  };
> -  buildbot-ui = buildbot.withPlugins (with self.buildbot-plugins; [ www ]);
> -  buildbot-full = buildbot.withPlugins (with self.buildbot-plugins; [ www console-view waterfall-view grid-view wsgi-dashboards ]);
> -

Might be worth adding aliases for these in `<nixpkgs/pkgs/top-level/aliases.nix>` for backwards compatibility. But considering it didn't work before, I doubt many people actually use this. Feel free to do whatever you think, I'm fine with or without aliases.

From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Fri, 12 Oct 2018 02:06:40 +0000
Message-ID: <45890.rc224653418@nixpkgs.nixlore.dev>
In-Reply-To: <45890.rc224616516@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.rc224616516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r224653418
X-GitHub-Login: lopsided98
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

I added the aliases.

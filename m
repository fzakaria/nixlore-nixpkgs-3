From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plone2nix.py, and generating expressions for other large python programs
Date: Mon, 04 Feb 2013 00:59:28 +0000
Message-ID: <283.c13059086@nixpkgs.nixlore.dev>
In-Reply-To: <283@nixpkgs.nixlore.dev>
References: <283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283#issuecomment-13059086
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We almost have a usable dev environment at the moment, except for the instance script. I stepped through quite a bit of the startup code (after bin/instance) and there seems to be multiple levels of sub-processes where the sys.path is fiddled with in various ways. In some cases there are modules in sys.path which are not in sys.modules and are not importable(!?). While it would be great to be able to use the normal ./bin/instance commands, I think I'll leave that for now and try instead to use a buildout recipe which only adds the custom eggs (i.e. not in /nix/store) and development packages to the PYTHONPATH and then starts a zope instance in foreground mode. It is already possible to run tests, so this (and ipzope support) should be pretty nice for development. For a decent deployment setup we probably want to forget about buildout scripts, and supervisor anyway, and instead try to use something like nixos modules and systemd.

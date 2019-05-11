From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: Fix a wrapping issue which overrides your PATH
Date: Sat, 11 May 2019 21:57:57 +0000
Message-ID: <61213.c491546898@nixpkgs.nixlore.dev>
In-Reply-To: <61213@nixpkgs.nixlore.dev>
References: <61213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61213#issuecomment-491546898
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Theoretically adding additional modules should work via $PYTHONPATH

I encountered a situation where this was not applicable for multiple reasons:
- scons is wrapped using python2Packages, so if one wanted to call a python3 script as part of the build this would not work
- I was dealing with a SConstruct file that did purposely ignore all environment variables except PATH

Both issues can be patched away for a nix-build of that particular package with the appropriate postPatch phase. However interactively using scons to build stuff requires applying these patches manually.
The patch I'm proposing would solve the issue at hand.
(There's actually also some projects I've found which require having scons running the same python version you want to build a project for, so I was thinking that we probably to have:
nixpkgs.python2Packages.scons, nixpkgs.python3Packagse.scons, nixpkgs.scons = nixpkgs.pythonPackages.scons)

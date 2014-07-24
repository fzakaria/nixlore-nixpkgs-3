From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix runtime dependencies for virtualenvwrapper
Date: Thu, 24 Jul 2014 22:15:21 +0000
Message-ID: <3365.c50085708@nixpkgs.nixlore.dev>
In-Reply-To: <3365@nixpkgs.nixlore.dev>
References: <3365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3365#issuecomment-50085708
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Are you sure? 

_Dependencies on other Perl packages can be specified in the buildInputs and propagatedBuildInputs attributes. If something is exclusively a build-time dependency, use buildInputs; if it’s (also) a runtime dependency, use propagatedBuildInputs. For instance, this builds a Perl module that has runtime dependencies on a bunch of other modules:_
([nixpkgs documentation](nixos.org/nixpkgs/manual/) -- 5.1 Perl)

Of course, Perl is not Python but I thought that it's the same rule. Previously I had to call `nix-shell -I nixpkgs=$HOME/git/nixpkgs -p pythonPackages.python pythonPackages.virtualenvwrapper pythonPackages.virtualenv pythonPackages.setuptools pythonPackages.stevedore` to enter a nix-shell. With the propagatedBuildInput fix I just need the following:

`nix-shell -I nixpkgs=$HOME/git/nixpkgs -p pythonPackages.virtualenvwrapper pythonPackages.python` and it works

If I look at other python packages (in NixOS),  I mostly see "nose" or other deps in "buildInputs" (just needed during build time) whereas propagatedBuildInputs contains "real" dependencies like django, pyusb or other stuff.

I'm fairly new to nix/nixos so please enlighten me :-)

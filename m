From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python says it cannot find SetupTools
Date: Mon, 22 May 2017 10:15:18 +0000
Message-ID: <25984.c303059099@nixpkgs.nixlore.dev>
In-Reply-To: <25984@nixpkgs.nixlore.dev>
References: <25984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25984#issuecomment-303059099
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within configuration.nix

environment.systemPackages = with pkgs; [
  python3Full
  python35Packages.pip
  python35Packages.setuptools
]

nixos-rebuild switch

Stable branch 17.03

Then I try to install this package:  https://github.com/flyingrub/scdl
via the command line per github instructions.  Running pip install or python3 ./setup both throw same error message:

Traceback (most recent call last):
  File "setup.py", line 4, in <module>
    from setuptools import setup, find_packages
ImportError: No module named 'setuptools'

Doesn't matter if I'm sudo or not error is the same.

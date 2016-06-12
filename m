From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Sun, 12 Jun 2016 22:51:10 +0000
Message-ID: <16199.c225465280@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-225465280
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the `.el` should live together with its `.py` file in a package. The `.el` finds its `.py` relative to itself, so the source should just be copied verbatim into `$out/share/emacs/`. 

In addition we need emacs to set environment variables, before it activates that mode. That is a `PYTHON` variable, which should point to a python to a python binary, as well as its `PYTHONPATH` extended with `pyqt` et al
The logic to assemble `PYTHONPATH` is usually accessed via `buildPythonPackage`. Maybe @ttuegel can comment on how this is expected to work within `emacsWithPackages`.

For testing locally, you can `nix-env -iA` the appropriate dependencies, then loading the mode into emacs should just work.

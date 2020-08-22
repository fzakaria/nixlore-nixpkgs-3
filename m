From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs elpy package with python dependencies
Date: Sat, 22 Aug 2020 16:46:44 +0000
Message-ID: <61885.c678663494@nixpkgs.nixlore.dev>
In-Reply-To: <61885@nixpkgs.nixlore.dev>
References: <61885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61885#issuecomment-678663494
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I avoid running `pip` as my main user (in fact I don't have it in $PATH at all), so I worked around this by making some of the requirements available in my user environment:

```nix
# ~/.config/nixpkgs/config.nix
{
  packageOverrides = pkgs: with pkgs; rec {
    # Packages needed by elpy and more generally for assisting python development
    pythonDev = self.python37.withPackages (
      ps: with ps; [ black jedi setuptools flake8 ]
    );
  };
}
```

Then I make them available with `nix-env -iA nixos.pythonDev`.

Additionally, I configure elpy to use the python interpreter from my profile:
```elisp
(setq elpy-rpc-python-command "~/.nix-profile/bin/python3")
(setq elpy-rpc-virtualenv-path 'global)
(setq python-shell-interpreter "~/.nix-profile/bin/python3")
```

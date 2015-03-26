From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Thu, 26 Mar 2015 10:10:09 +0000
Message-ID: <66.c86434489@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-86434489
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a little difficulty combining `nix-shell` with `virtualenv`. I'm currently working on project which uses a specific version of the tornado web framework. Sadly not everyone use `nix` so we have a classic `requirements.txt` file with all the pinned dependencies.

default.nix:
```
with import <nixpkgs> {}; {
  projectEnv = stdenv.mkDerivation {
    name = "project-env";
    buildInputs = [ stdenv python34 python34Packages.ipython python34Packages.virtualenv ];
    shellHook = ''
      [ -d venv ] && rm -r venv
      virtualenv --python=python3.4 venv
      . venv/bin/activate
      # "activate" doesn't work if it's the last command in the shellHook, so
      # we have to execute one more:
      true
    '';
  };
}
```
requirements.txt
```
# necessary modules during runtime
tornado==4.0.2
```
calling `nix-shell .` followed by a `pip freeze` shows that  `tornado==3.2` has been installed. This is due to `python34Packages.ipython` which depends on (an older) tornado version.

Is there a _workaround_ for this? something like a lower priority for PYTHONPATH?

cc: @domenkozar

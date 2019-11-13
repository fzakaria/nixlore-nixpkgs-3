From: "scoates" <scoates@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Wed, 13 Nov 2019 16:22:49 +0000
Message-ID: <71178.c553477793@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-553477793
X-GitHub-Login: scoates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status: seems to be fixed for me after a bunch of updates, and changing my `shell.nix` files to use `python37.withPackages` instead of `python37Packages`, and wiping out my virtualenvs (to rebuild)… (and waiting for lorri to catch up).

Example `shell.nix` in case it's helpful to others:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "sample-dev";
  env = buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
    (python37.withPackages (pypkgs: [ pypkgs.pip pypkgs.virtualenv ]))
    pipenv
    (buildEnv { name = "python-packages-bin-only"; paths = [
      awscli
    ]; })
  ];
  shellHook = ''
    # set SOURCE_DATE_EPOCH so that we can use python wheels
    SOURCE_DATE_EPOCH=$(date +%s)
  '';
}
```
Another vote to close this issue, here, from me.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Fri, 14 Jun 2019 01:26:34 +0000
Message-ID: <63092.r249673428@nixpkgs.nixlore.dev>
In-Reply-To: <63092@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#pullrequestreview-249673428
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @mmahut, what follows is a general review and then a more detailed
one for each commit.

Each package should reference its depedencies directly instead of
using `pythonPackages`. And in general we need to enable tests
which may require fetching from github.

- `pythonPackages.PTable: init at 0.9.2`

Please normalize the attribute name to `ptable` and also `pname`.
###### note you'll need to manually give `fetchPypi` the non normalized `pname`
The commit msg should reflect this change.

Also we should build from the latest commit on GitHub, see https://github.com/kxxoling/PTable/issues/27.
You'll then will be able to enable the [tests](https://github.com/kxxoling/PTable/blob/master/Makefile#L9).


- `pythonPackages.inquirer: init at 2.6.3`

Please enable tests.
Looking at [requirements-dev.txt](https://github.com/magmax/python-inquirer/blob/master/requirements-dev.txt) and the [Makefile](https://github.com/magmax/python-inquirer/blob/master/Makefile) will be helpful.

- `pythonPackages.readchar: init at 2.0.1`

Fetching from PyPi's wheels appear to be to complex and it won't be automatically updated.
Please use `fetchFromGitHub` and enable [tests](https://github.com/magmax/python-readchar/blob/master/setup.py#L67). The [`setup_requires`](https://github.com/magmax/python-readchar/blob/master/setup.py#L78) will need to be in `nativeBuildInputs` btw.

- `pythonPackages.validate_email: init at 1.3`

Please normalize the attribute name to `validate-email` and also `pname`.
The commit msg should reflect this change.

- `pythonPackages.togglCli: init at 2.1.0`

Please normalize the attribute name to `toggle-cli` and also `pname`.
The commit msg should reflect this change.

We also need to correct the dependency declaration for the [`setup_requires`](https://github.com/AuHau/toggl-cli/blob/master/setup.py#L5) `pbr` and `twine`.
They should be `nativeBuildInputs` and `pbr` should also be a `checkInputs` because we need it for tests.

And on the topic of tests we should enable them.

- `Adding pythonPackages.{togglCli,validate_email,readchar,PTable,inquirer}`

Unfortunately this is going to require some git rewriting because each commit that
`init`s should also add itself to `python-packages.nix`.

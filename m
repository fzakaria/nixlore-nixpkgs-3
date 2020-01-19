From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2p: init at 0.7.0
Date: Sun, 19 Jan 2020 13:29:55 +0000
Message-ID: <77981.rc368294113@nixpkgs.nixlore.dev>
In-Reply-To: <77981.rc368237891@nixpkgs.nixlore.dev>
References: <77981@nixpkgs.nixlore.dev> <77981.rc368237891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77981#discussion_r368294113
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "aria2p";
> +  version = "0.7.0";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0aaricdj4kvd08m5a8f1bjlcndfdsac3mc0wain8fg0m2djsx2pq";
> +  };

Had to change many things to comply with this requirement:
- `aria2p` relies on `poetry` to build from source
- `poetry` silently creates a virtualenv inside `$HOME`, which is forbidden with `nix`; it is possible to change the virtualenv location (cf https://python-poetry.org/docs/configuration/) but this is only available from versions > 1.0
- current `nixpkgs` has an old version of `poetry`; upgrading it requires upgrading other tools, namely: `cachy`, `clikit`, `importlib-metadata`, `keyring`
- tests for `aria2p` are not all stable/deterministic; they rely on actually running an `aria2c` daemon and communicating with it, I observed some race conditions and deadlocks so I had to disable some of the tests

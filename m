From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2p: init at 0.7.0
Date: Sun, 19 Jan 2020 20:46:23 +0000
Message-ID: <77981.rc368321331@nixpkgs.nixlore.dev>
In-Reply-To: <77981.rc368237891@nixpkgs.nixlore.dev>
References: <77981@nixpkgs.nixlore.dev> <77981.rc368237891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77981#discussion_r368321331
X-GitHub-Login: jonringer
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

oh

> Had to change many things to comply with this requirement:
> 
>     * `aria2p` relies on `poetry` to build from source


This is do-able with `pkgs.poetry` right now, but seeing as you later say there's not much value from the tests, then I'm fine with skipping this package. Please just comment why tests are failing

>     `poetry` silently creates a virtualenv inside `$HOME`, which is forbidden with `nix`; it is possible to change the virtualenv location (cf https://python-poetry.org/docs/configuration/) but this is only available from versions > 1.0


```
  preCheck = ''
    export HOME=$TMPDIR
```

>     * current `nixpkgs` has an old version of `poetry`; upgrading it requires upgrading other tools, namely: `cachy`, `clikit`, `importlib-metadata`, `keyring`


pythonPackages.poetry is out of date while pypa enables bootstrapping (I think, at the very least poetry>1.0 now needs a previous poetry to bootstrap). 

However, pkgs.poetry is at the latest
```
$ nix eval -f . poetry.version
"1.0.2"
```
https://pypi.org/project/poetry/

>     * tests for `aria2p` are not all stable/deterministic; they rely on actually running an `aria2c` daemon and communicating with it, I observed some race conditions and deadlocks so I had to disable some of the tests


If that is the case, then just comment that it is flaky. Generally you can salvage some unit tests in these cases.

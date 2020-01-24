From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safety: init at 1.8.5
Date: Fri, 24 Jan 2020 00:25:36 +0000
Message-ID: <78258.rc370423873@nixpkgs.nixlore.dev>
In-Reply-To: <78258.patch.c4a81ddbc60a@nixpkgs.nixlore.dev>
References: <78258@nixpkgs.nixlore.dev> <78258.patch.c4a81ddbc60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78258#discussion_r370423873
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "dparse";
> +  version = "0.4.1";
> +
> +  buildInputs = [ six pyyaml packaging ];
> +
> +  # Inpure integration tests
> +  doCheck = false;

you can ignore specific tests with pytest. It's still good to include unit tests:
```
  checkPhase = ''
    pytest --ignore=some_file.py -k 'not bad_test'
```

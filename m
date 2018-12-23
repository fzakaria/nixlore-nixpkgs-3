From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cli-helpers: fix missing dependencies
Date: Sun, 23 Dec 2018 10:01:27 +0000
Message-ID: <52692.rc243758229@nixpkgs.nixlore.dev>
In-Reply-To: <52692.rc243744668@nixpkgs.nixlore.dev>
References: <52692@nixpkgs.nixlore.dev> <52692.rc243744668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52692#discussion_r243758229
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
> @@ -19,12 +21,13 @@ buildPythonPackage rec {
>    };
>  
>    propagatedBuildInputs = [
> +    configobj
>      terminaltables
>      tabulate
>      wcwidth

This was the initial failure as I have indicated in motivation.

Even in master (e.g. 3d5025ba79d) there is currently a reproducible failure:

```
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs
nix-build -E 'with import ./. { }; pgcli'
```

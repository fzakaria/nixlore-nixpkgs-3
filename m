From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cli-helpers: fix missing dependencies
Date: Sun, 23 Dec 2018 15:56:08 +0000
Message-ID: <52692.rc243768347@nixpkgs.nixlore.dev>
In-Reply-To: <52692.rc243744668@nixpkgs.nixlore.dev>
References: <52692@nixpkgs.nixlore.dev> <52692.rc243744668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52692#discussion_r243768347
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

@dotlambda sorry, I thought you were commenting the change, not just the last line. 

I have tried removing `wcwidth` and I get the following error:

```
Collecting wcwidth; extra == "widechars" (from tabulate[widechars]>=0.8.2->cli-helpers==1.1.0)
  Could not find a version that satisfies the requirement wcwidth; extra == "widechars" (from tabulate[widechars]>=0.8.2->cli-helpers==1.1.0) (from versions: )
No matching distribution found for wcwidth; extra == "widechars" (from tabulate[widechars]>=0.8.2->cli-helpers==1.1.0)
builder for '/nix/store/18wzsymnny12jm8vyc930fhbzkpr7qg8-python3.7-cli_helpers-1.1.0.drv' failed with exit code 1
```

Seems to me as a propagated dependency.

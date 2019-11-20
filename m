From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Wed, 20 Nov 2019 16:56:04 +0000
Message-ID: <71166.rc348628560@nixpkgs.nixlore.dev>
In-Reply-To: <71166@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r348628560
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rx/3.0.nix b/pkgs/development/python-modules/rx/3.0.nix
> @@ -0,0 +1,31 @@
> [...]
> +, lib
> +, pytest
> +, pytest-asyncio
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Rx";
> +  version = "3.0.1";

We can only have 1 version of package in nixpkgs, this is to avoid situations where two packages bring into the two versions as dependencies, only one of them will be able to be used at runtime.

If you're freezing 1.6 for python2, then that's different, and you will need to add something similar to:

```
  imbalanced-learn =
    if isPy27 then
      callPackage ../development/python-modules/imbalanced-learn/0.4.nix { }
    else
      callPackage ../development/python-modules/imbalanced-learn { };
```
this way, only version is visible for a given interpreter.

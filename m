From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fiona: fix tests on py27 by including mock in checkInputs
Date: Sun, 05 May 2019 03:02:18 +0000
Message-ID: <60936.rc281001975@nixpkgs.nixlore.dev>
In-Reply-To: <60936.patch.171642e8b761@nixpkgs.nixlore.dev>
References: <60936@nixpkgs.nixlore.dev> <60936.patch.171642e8b761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60936#discussion_r281001975
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
> @@ -35,6 +35,7 @@ buildPythonPackage rec {
>    checkInputs = [
>      pytest
>      boto3
> +    mock

looking at the setup.py, `mock` should be only [installed on python<3.4](https://github.com/Toblerity/Fiona/blob/1.8.6/setup.py#L286) i.e.
```
    ++ stdenv.lib.optionals (pythonOlder "3.4") [ mock ];
```
besides that, LGTM

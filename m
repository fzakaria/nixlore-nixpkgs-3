From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.serversyncstorage: disable if cornice.version != 0.17
Date: Thu, 25 Apr 2019 10:03:45 +0000
Message-ID: <59884.rc278482179@nixpkgs.nixlore.dev>
In-Reply-To: <59884.patch.dbc51f436d0a@nixpkgs.nixlore.dev>
References: <59884@nixpkgs.nixlore.dev> <59884.patch.dbc51f436d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59884#discussion_r278482179
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
> @@ -38,6 +37,7 @@ buildPythonPackage rec {
>    ];
>  
>    meta = with stdenv.lib; {
> +    broken = !(isPy27 && cornice.version == "0.17");

It seems like syncserver builds just fine with cornice overridden to 0.20.0 as well. So this should probably be
```suggestion
    broken = lib.versionAtLeast cornice.version "1.0.0";
```
@Nadrieril Why did you pin it to 0.17?

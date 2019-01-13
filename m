From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.httpretty: disable broken test on aarch64
Date: Sun, 13 Jan 2019 11:19:31 +0000
Message-ID: <53822.rc247342475@nixpkgs.nixlore.dev>
In-Reply-To: <53822.patch.2c900c5c59b8@nixpkgs.nixlore.dev>
References: <53822@nixpkgs.nixlore.dev> <53822.patch.2c900c5c59b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53822#discussion_r247342475
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpretty/default.nix b/pkgs/development/python-modules/httpretty/default.nix
> @@ -22,6 +22,8 @@ buildPythonPackage rec {
>      sha256 = "01b52d45077e702eda491f4fe75328d3468fd886aed5dcc530003e7b2b5939dc";
>    };
>  
> +  patches = stdenv.lib.optional (stdenv.hostPlatform.system == "aarch64-linux") ./disable-aarch64-failing-tests.patch;

```suggestion
  patches = stdenv.lib.optional (stdenv.isAarch64) ./disable-aarch64-failing-tests.patch;
```

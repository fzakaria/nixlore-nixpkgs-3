From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lip: init at 1.1.0
Date: Sat, 26 Jan 2019 14:02:08 +0000
Message-ID: <52944.rc251200135@nixpkgs.nixlore.dev>
In-Reply-To: <52944.r196788873@nixpkgs.nixlore.dev>
References: <52944@nixpkgs.nixlore.dev> <52944.r196788873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52944#discussion_r251200135
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cfn_flip/default.nix b/pkgs/development/tools/cfn_flip/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "11fn4capv4137qsq8lgi1dmx6q5f5q83mlrhjhsvi6pkn3nibynk";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ six pyyaml click tox pytestrunner ];

```suggestion
  propagatedBuildInputs = with python3Packages; [ six pyyaml click ];
```

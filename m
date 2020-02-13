From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dill: enable tests
Date: Thu, 13 Feb 2020 17:11:58 +0000
Message-ID: <78215.rc379000187@nixpkgs.nixlore.dev>
In-Reply-To: <78215.patch.215fac2ee0f2@nixpkgs.nixlore.dev>
References: <78215@nixpkgs.nixlore.dev> <78215.patch.215fac2ee0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78215#discussion_r379000187
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
> @@ -13,15 +13,18 @@ buildPythonPackage rec {
>      sha256 = "42d8ef819367516592a825746a18073ced42ca169ab1f5f4044134703e7a049c";
>    };

```suggestion

  # python 2 can't import a test fixture
  doCheck = !isPy27;
```

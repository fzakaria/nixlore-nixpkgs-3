From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nest-asyncio: build without tests
Date: Tue, 21 Jan 2020 21:35:24 +0000
Message-ID: <78214.rc369255300@nixpkgs.nixlore.dev>
In-Reply-To: <78214.patch.1cb8aac84775@nixpkgs.nixlore.dev>
References: <78214@nixpkgs.nixlore.dev> <78214.patch.1cb8aac84775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78214#discussion_r369255300
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nest-asyncio/default.nix b/pkgs/development/python-modules/nest-asyncio/default.nix
> @@ -14,6 +14,11 @@ buildPythonPackage rec {
>      sha256 = "7d4d7c1ca2aad0e5c2706d0222c8ff006805abfd05caa97e6127c8811d0f6adc";
>    };
>  
> +  # tests not packaged with source dist as of 1.2.1/1.2.2, and
> +  # can't check tests out of GitHub easily without specific commit IDs (no tagged releases)
> +  doCheck = false;
> +  pythonCheckImports = [ "nest_asyncio" ];

```suggestion
  pythonImportsCheck = [ "nest_asyncio" ];
```

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fastparquet: 0.2.1 -> 0.3.2
Date: Mon, 02 Dec 2019 22:59:16 +0000
Message-ID: <74853.rc352905185@nixpkgs.nixlore.dev>
In-Reply-To: <74853.patch.437a1dd050ec@nixpkgs.nixlore.dev>
References: <74853@nixpkgs.nixlore.dev> <74853.patch.437a1dd050ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74853#discussion_r352905185
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -27,8 +22,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ numba numpy pandas thrift ];
>    checkInputs = [ pytest python-snappy lz4 ];
>  
> -  # test_data/ missing in PyPI tarball
> -  doCheck = false;
> +  doCheck = true;

for buildPythonPackage, doCheck defaults to true
```suggestion
```

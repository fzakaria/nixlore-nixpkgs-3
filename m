From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some downloads in release-18.03 branch
Date: Fri, 30 Mar 2018 15:43:09 +0000
Message-ID: <38113.rc178314615@nixpkgs.nixlore.dev>
In-Reply-To: <38113.rc178313293@nixpkgs.nixlore.dev>
References: <38113@nixpkgs.nixlore.dev> <38113.rc178313293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38113#discussion_r178314615
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography_vectors/default.nix b/pkgs/development/python-modules/cryptography_vectors/default.nix
> @@ -8,8 +8,8 @@ buildPythonPackage rec {
>    pname = "cryptography_vectors";
>    version = "2.1.4";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> +  src = fetchurl {
> +    url = "https://pypi.python.org/packages/de/35/bb4e1e0c182b4f84d9737240d774ec347bea9a7f652e098e4a063c25d24e/${pname}-${version}.tar.gz";

Perhaps that was a temporary problem. Yesterday I had:
```
error: unable to download 'https://files.pythonhosted.org/packages/source/c/cryptography_vectors/cryptography_vectors-2.1.4.tar.gz': HTTP error 404 (curl error: No error)
```
Anyway, I dropped that commit.

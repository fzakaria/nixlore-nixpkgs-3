From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.block-io: fix incorrect dependency version
Date: Wed, 27 Feb 2019 14:24:06 +0000
Message-ID: <56462.rc260770796@nixpkgs.nixlore.dev>
In-Reply-To: <56462.patch.5032ce45e3a7@nixpkgs.nixlore.dev>
References: <56462@nixpkgs.nixlore.dev> <56462.patch.5032ce45e3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56462#discussion_r260770796
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -9,6 +9,13 @@ buildPythonPackage rec {
>      sha256 = "4909d58b32ab7f93d3cd83fa4bbe4edef42ab7566f016bdb6a405a0d8b1907c9";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/BlockIo/block_io-python/pull/18.patch";

```suggestion
      url = "https://github.com/BlockIo/block_io-python/commit/8ec0a0cd1afcfcb439d6dc306d8497dd9e4a0993.patch";
```
The content of a PR can change.

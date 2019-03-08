From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopencl: fix build
Date: Fri, 08 Mar 2019 00:33:00 +0000
Message-ID: <56082.rc263627087@nixpkgs.nixlore.dev>
In-Reply-To: <56082.patch.94c3ac257475@nixpkgs.nixlore.dev>
References: <56082@nixpkgs.nixlore.dev> <56082.patch.94c3ac257475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56082#discussion_r263627087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -9,6 +9,13 @@ buildPythonPackage rec {
>      sha256 = "1kz1z2cg3q901q9spkdhksmcfiskaghzmbb9ivr5mva856yvnak4";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = https://github.com/pybind/pybind11/commit/44a40dd61e5178985cfb1150cf05e6bfcec73042.patch;
> +      sha256 = "1w55ldna72gdx481j9qxj6mah106i2p7ihvsml19l2lld54ylrfy";

```suggestion
      sha256 = "047nzyfsihswdva96hwchnp4gj2mlbiqvmkdnhxrfi9sji8x31ka";
```

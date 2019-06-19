From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.caffe: fix caffe python bindings
Date: Wed, 19 Jun 2019 13:41:53 +0000
Message-ID: <63324.rc295303251@nixpkgs.nixlore.dev>
In-Reply-To: <63324.rc295271389@nixpkgs.nixlore.dev>
References: <63324@nixpkgs.nixlore.dev> <63324.rc295271389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63324#discussion_r295303251
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
> @@ -73,9 +73,17 @@ stdenv.mkDerivation rec {
> [...]
>                  ;
>  
> -  propagatedBuildInputs = lib.optional pythonSupport python.pkgs.protobuf;
> -
> -  outputs = [ "bin" "out"];
> +  propagatedBuildInputs = lib.optionals pythonSupport (
> +    # requirements.txt
> +    let pp = python.pkgs; in ([

in nixpkgs tree:

```
$ nix-shell -p python3Packages.caffe -p python3
$ which python
/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python
$ python
import caffe
```

works as expected for me (including my patch, on a centos VM).

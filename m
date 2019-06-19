From: "avitex" <avitex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.caffe: fix caffe python bindings
Date: Wed, 19 Jun 2019 13:53:00 +0000
Message-ID: <63324.rc295309214@nixpkgs.nixlore.dev>
In-Reply-To: <63324.rc295271389@nixpkgs.nixlore.dev>
References: <63324@nixpkgs.nixlore.dev> <63324.rc295271389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63324#discussion_r295309214
X-GitHub-Login: avitex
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

You don't need to specify python3 as an extra package, python3Packages.xxx internally requires it.
I'm on nixos 19.03. Try adding the pure arg `--pure` to nix-shell. Your patch is not working for me.

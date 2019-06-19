From: "avitex" <avitex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.caffe: fix caffe python bindings
Date: Wed, 19 Jun 2019 15:16:50 +0000
Message-ID: <63324.rc295356296@nixpkgs.nixlore.dev>
In-Reply-To: <63324.rc295271389@nixpkgs.nixlore.dev>
References: <63324@nixpkgs.nixlore.dev> <63324.rc295271389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63324#discussion_r295356296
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

> If this flag is specified, the environment is almost entirely cleared before the interactive shell is started, so you get an environment that more closely corresponds to the “real” Nix build. A few variables, in particular HOME, USER and DISPLAY, are retained. Note that ~/.bashrc and (depending on your Bash installation) /etc/bashrc are still sourced, so any variables set there will affect the interactive shell.

AKA, if `PYTHONPATH` is leaking in somehow, that might explain why.
I'm off to sleep now friend. G'night

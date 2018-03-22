From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Thu, 22 Mar 2018 04:34:10 +0000
Message-ID: <37608.rc176306303@nixpkgs.nixlore.dev>
In-Reply-To: <37608.patch.e215aef44365@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev> <37608.patch.e215aef44365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#discussion_r176306303
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -105,11 +109,32 @@ let
> [...]
> +        echo "#!/usr/bin/env bash" >> test.sh
> +        chmod +x test.sh
> +        declare -px >> test.sh
> +        cp test.sh cc.sh
> +        cp test.sh cxx.sh
> +        cp test.sh ld.sh
> +
> +        echo "(clang \"\$@\" ) || (clang++ \"\$@\" )" >> cc.sh

Have you tried just doing "clang++" for this? I think that clang++ should support both (although some of the Nix purity stuff may break this).

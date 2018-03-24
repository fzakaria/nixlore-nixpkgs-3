From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Sat, 24 Mar 2018 18:38:15 +0000
Message-ID: <37608.rc176916683@nixpkgs.nixlore.dev>
In-Reply-To: <37608.rc176306303@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev> <37608.rc176306303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#discussion_r176916683
X-GitHub-Login: lukeadams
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

I initially tried this, but it caused failures when building a few dependencies (I think mostly Protobuf). I'll try to find a log so I can at least put a comment explaining it.

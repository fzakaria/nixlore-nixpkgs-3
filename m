From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Wed, 15 Nov 2017 17:02:10 +0000
Message-ID: <31551.rc151189218@nixpkgs.nixlore.dev>
In-Reply-To: <31551.rc150409367@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev> <31551.rc150409367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#discussion_r151189218
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/default.nix b/pkgs/development/libraries/science/math/cudnn/default.nix
> @@ -9,9 +9,10 @@ in
> [...]
>    cudnn_cudatoolkit7 = generic rec {
> -    version = "4.0";
> +    # Old URL is v4 instead of v4.0 for some reason...
> +    version = "4";
>      cudatoolkit = cudatoolkit7;
> -    srcName = "cudnn-${cudatoolkit.majorVersion}-linux-x64-v${version}-prod.tgz";
> +    srcName = "cudnn-${cudatoolkit.majorVersion}-linux-x64-v4.0-prod.tgz";
>      sha256 = "0zgr6qdbc29qw6sikhrh6diwwz7150rqc8a49f2qf37j2rvyyr2f";

Correct hash is `01a4v5j4v9n2xjqcc4m28c3m67qrvsx87npvy7zhx7w8smiif2fd`
I'll update this PR friday

From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.12.0 -> 1.12.3
Date: Tue, 19 Nov 2019 09:54:21 +0000
Message-ID: <73696.rc347826302@nixpkgs.nixlore.dev>
In-Reply-To: <73696.patch.e3e12f204fdb@nixpkgs.nixlore.dev>
References: <73696@nixpkgs.nixlore.dev> <73696.patch.e3e12f204fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73696#discussion_r347826302
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -37,43 +37,48 @@ let newPython = python3.override {
> [...]
> -    future node-semver patch pygments pluginbase
> -    pyjwt pylint pyyaml requests six tqdm
> -  ];
> -
>    checkPhase = ''
> -    export HOME="$TMP/conan-home"
> -    mkdir -p "$HOME"
> +    export HOME=$TMPDIR

$TMPDIR is not set on most distributions

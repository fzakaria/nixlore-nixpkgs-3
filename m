From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.12.0 -> 1.12.3
Date: Tue, 19 Nov 2019 15:35:01 +0000
Message-ID: <73696.rc347996460@nixpkgs.nixlore.dev>
In-Reply-To: <73696.rc347826302@nixpkgs.nixlore.dev>
References: <73696@nixpkgs.nixlore.dev> <73696.rc347826302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73696#discussion_r347996460
X-GitHub-Login: jonringer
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

This is the check phase, it is set for nix builds

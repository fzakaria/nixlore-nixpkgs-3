From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver: add mypy support
Date: Sat, 09 Nov 2019 12:06:08 +0000
Message-ID: <73033.rc344441326@nixpkgs.nixlore.dev>
In-Reply-To: <73033.patch.03e6ca15e205@nixpkgs.nixlore.dev>
References: <73033@nixpkgs.nixlore.dev> <73033.patch.03e6ca15e205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73033#discussion_r344441326
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -26,14 +26,17 @@ in rec {
> [...]
>  
>      preferLocalBuild = true;
>  
>      doCheck = true;
>      checkPhase = ''
> +      mypy --disallow-untyped-defs \
> +           --no-implicit-optional \
> +           --ignore-missing-imports ${testDriverScript}

why is the ignore missing imports part necessary?

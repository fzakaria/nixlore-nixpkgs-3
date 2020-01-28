From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mynewt-newt: 1.3.0 -> 1.7.0, use buildGoModule
Date: Tue, 28 Jan 2020 23:52:35 +0000
Message-ID: <77516.rc372123839@nixpkgs.nixlore.dev>
In-Reply-To: <77516.patch.eb0c48b1c202@nixpkgs.nixlore.dev>
References: <77516@nixpkgs.nixlore.dev> <77516.patch.eb0c48b1c202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77516#discussion_r372123839
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/mynewt-newt/default.nix b/pkgs/tools/package-management/mynewt-newt/default.nix
> @@ -1,19 +1,23 @@
> [...]
>      rev = "mynewt_${builtins.replaceStrings ["."] ["_"] version}_tag";
> -    sha256 = "0ia6q1wf3ki2yw8ngw5gnbdrb7268qwi078j05f8gs1sppb3g563";
> +    sha256 = "0rwn4ghh7kal8csxlh0w1p29b5m1nam9lkrxla5wdfhnzbsg8hfa";
>    };
>  
> +  patches = [
> +    ./0001-Use-detached-head-instead-of-local-branches.patch
> +    ./0002-Mcuboot-hack-to-prevent-newt-upgrade-failure.patch

please use `fetchpatch` for these commits https://github.com/apache/mynewt-newt/commit/6a51e35565323ebe8feb8d1aa6e00960b6ce662e https://github.com/apache/mynewt-newt/commit/7d4ef3fe65a9a83cc58e7bd973654ad235cc68bc
Besides that, LGTM

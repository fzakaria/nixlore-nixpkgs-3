From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mynewt-newt: 1.3.0 -> 1.7.0, use buildGoModule
Date: Fri, 31 Jan 2020 17:59:18 +0000
Message-ID: <77516.rc373608480@nixpkgs.nixlore.dev>
In-Reply-To: <77516.rc372123839@nixpkgs.nixlore.dev>
References: <77516@nixpkgs.nixlore.dev> <77516.rc372123839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77516#discussion_r373608480
X-GitHub-Login: Thra11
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

Done. Thanks for the review!

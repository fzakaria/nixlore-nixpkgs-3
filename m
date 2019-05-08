From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 08 May 2019 13:56:34 +0000
Message-ID: <60943.rc282077971@nixpkgs.nixlore.dev>
In-Reply-To: <60943.patch.5bec9dc65b46@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev> <60943.patch.5bec9dc65b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#discussion_r282077971
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -76,11 +76,12 @@ in stdenv.mkDerivation {
> [...]
>      ./qtx11extras.patch
> -    (fetchpatch {
> -      name = "010-qt-5.11.patch";
> -      url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/010-qt-5.11.patch?h=packages/virtualbox";
> -      sha256 = "0hjx99pg40wqyggnrpylrp5zngva4xrnk7r90i0ynrqc7n84g9pn";
> -    })
> +    # https://www.virtualbox.org/ticket/18620
> +    ./fix_kbuild.patch

instead shipping patches via nixpkgs, can we use fetchpatch here and fetch from their issue tracker?

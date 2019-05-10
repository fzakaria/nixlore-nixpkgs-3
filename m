From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Fri, 10 May 2019 13:09:06 +0000
Message-ID: <60943.rc282875857@nixpkgs.nixlore.dev>
In-Reply-To: <60943.rc282077971@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev> <60943.rc282077971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#discussion_r282875857
X-GitHub-Login: grahamc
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

Nixpkgs policy is to not include patches when possible. Many of the patches in Nixpkgs are added under the same "well there are other patches in here...", but it is generally wrong. When possible (like in most of these cases) the patches should be included via fetchpatch.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: fix build with bash-completion 2.10
Date: Fri, 24 Apr 2020 09:46:27 +0000
Message-ID: <85919.rc414443643@nixpkgs.nixlore.dev>
In-Reply-To: <85919.patch.d655b917c1f5@nixpkgs.nixlore.dev>
References: <85919@nixpkgs.nixlore.dev> <85919.patch.d655b917c1f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85919#discussion_r414443643
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
> @@ -25,6 +25,12 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/mobile-shell/mosh/commit/e5f8a826ef9ff5da4cfce3bb8151f9526ec19db0.patch";
>        sha256 = "15518rb0r5w1zn4s6981bf1sz6ins6gpn2saizfzhmr13hw4gmhm";
>      })
> +    # Fix build with bash-completion 2.10
> +    # https://github.com/mobile-shell/mosh/pull/1095
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/mobile-shell/mosh/pull/1095.patch";

This is pointing to a mutable location - better use something less mutable, like `https://github.com/mobile-shell/mosh/pull/1095/commits/$commitID.patch`

But I also see https://github.com/mobile-shell/mosh/pull/1095 is still a draft and undergoing changes, so marking this as a draft too.

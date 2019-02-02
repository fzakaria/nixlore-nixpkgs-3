From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifdtool: init at 4.9
Date: Sat, 02 Feb 2019 11:36:02 +0000
Message-ID: <55066.rc253263021@nixpkgs.nixlore.dev>
In-Reply-To: <55066.rc253260283@nixpkgs.nixlore.dev>
References: <55066@nixpkgs.nixlore.dev> <55066.rc253260283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55066#discussion_r253263021
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ifdtool/default.nix b/pkgs/tools/misc/ifdtool/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ifdtool-${version}";
> +  version = "4.9";
> +
> +  src = fetchgit {
> +    url = "http://review.coreboot.org/p/coreboot";

It might be that this `sha256sum`already existed in your nix-store - try replacing it in both expressions with known-wrong hashes (all zeroes) and build again.

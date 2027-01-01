From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fclones: fix build
Date: Fri, 01 Jan 2027 20:26:29 +0000
Message-ID: <609530.rc5118732182@nixpkgs.nixlore.dev>
In-Reply-To: <609530.rc5116707428@nixpkgs.nixlore.dev>
References: <609530@nixpkgs.nixlore.dev> <609530.rc5116707428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609530#discussion_r5118732182
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101202629.m4CuLvcKU_mDUyemhQi12QU4bzvE4BEJKqOAkk8PMa4@z>

> diff --git a/pkgs/by-name/fc/fclones/package.nix b/pkgs/by-name/fc/fclones/package.nix
> @@ -29,6 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    checkFlags = [
>      # ofborg sometimes fails with "Resource temporarily unavailable"
>      "--skip=cache::test::return_none_if_different_transform_was_used"
> +    # Nix sandbox returns ENOTSUP for xattrs
> +    "--skip=reflink::test::test_reflink_command_fills_file_with_content_anyos"

This consistently failed for me, but it may be due to the fact that I'm running ZFS.  What's your FS?

Edit: also it fails on Hydra.

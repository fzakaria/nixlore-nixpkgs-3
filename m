From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fclones: fix build
Date: Fri, 01 Jan 2027 20:48:10 +0000
Message-ID: <609530.rc5118822997@nixpkgs.nixlore.dev>
In-Reply-To: <609530.rc5116707428@nixpkgs.nixlore.dev>
References: <609530@nixpkgs.nixlore.dev> <609530.rc5116707428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609530#discussion_r5118822997
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fclones/package.nix b/pkgs/by-name/fc/fclones/package.nix
> @@ -29,6 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    checkFlags = [
>      # ofborg sometimes fails with "Resource temporarily unavailable"
>      "--skip=cache::test::return_none_if_different_transform_was_used"
> +    # Nix sandbox returns ENOTSUP for xattrs
> +    "--skip=reflink::test::test_reflink_command_fills_file_with_content_anyos"

It seems to be a flaky test from what I could tell, IMO I'd just skip it.

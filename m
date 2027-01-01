From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fclones: fix build
Date: Fri, 01 Jan 2027 13:13:38 +0000
Message-ID: <609530.rc5116707428@nixpkgs.nixlore.dev>
In-Reply-To: <609530.patch.c6dc6176134b@nixpkgs.nixlore.dev>
References: <609530@nixpkgs.nixlore.dev> <609530.patch.c6dc6176134b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609530#discussion_r5116707428
X-GitHub-Login: sikmir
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

What is wrong with `test_reflink_command_fills_file_with_content_anyos`?
```
test reflink::test::test_reflink_command_fills_file_with_content_anyos ... ok
test reflink::test::test_reflink_command_fills_file_with_content_not_ioctl_linux ... FAILED
test reflink::test::test_reflink_command_works_with_files_too_large_anyos ... FAILED
```

From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Sun, 08 Mar 2020 13:40:53 +0000
Message-ID: <82051.rc389370566@nixpkgs.nixlore.dev>
In-Reply-To: <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev> <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#discussion_r389370566
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/armv5tel.nix b/pkgs/stdenv/linux/bootstrap-files/armv5tel.nix
> @@ -1,12 +1,17 @@
>  {
> +  # Note: do not use Hydra as a source URL. Ask a member of the
> +  # infrastructure team to mirror the job.
>    busybox = import <nix/fetchurl.nix> {
> -    url = https://hydra.nixos.org/build/112609163/download/2/busybox;
> -    sha256 = "0dc5471dc6a5f69ad98eb7445f51a61e88aa5792d7a677025bf012bdb513b763";
> +    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.armv5tel.dist/latest
> +    # from build: https://hydra.nixos.org/build/113692702

The build url in the comment is the same for all three architectures, and points to an armv7l build.

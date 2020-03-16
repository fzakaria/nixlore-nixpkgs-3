From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Mon, 16 Mar 2020 22:52:55 +0000
Message-ID: <82051.rc393353359@nixpkgs.nixlore.dev>
In-Reply-To: <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev> <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#discussion_r393353359
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/armv5tel.nix b/pkgs/stdenv/linux/bootstrap-files/armv5tel.nix
> @@ -1,12 +1,18 @@
> [...]
> +  # Note: do not use Hydra as a source URL. Ask a member of the
> +  # infrastructure team to mirror the job.
>    busybox = import <nix/fetchurl.nix> {
> -    url = https://hydra.nixos.org/build/112609163/download/2/busybox;
> -    sha256 = "0dc5471dc6a5f69ad98eb7445f51a61e88aa5792d7a677025bf012bdb513b763";
> +    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.armv5tel.dist/latest
> +    # from build: https://hydra.nixos.org/build/114203025
> +    url = http://tarballs.nixos.org/stdenv-linux/armv5tel/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox;

```suggestion
    url = "http://tarballs.nixos.org/stdenv-linux/armv5tel/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox";
```

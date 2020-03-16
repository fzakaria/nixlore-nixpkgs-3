From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Mon, 16 Mar 2020 22:53:37 +0000
Message-ID: <82051.rc393353554@nixpkgs.nixlore.dev>
In-Reply-To: <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev> <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#discussion_r393353554
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/armv7l.nix b/pkgs/stdenv/linux/bootstrap-files/armv7l.nix
> @@ -1,12 +1,18 @@
> [...]
> +  # Note: do not use Hydra as a source URL. Ask a member of the
> +  # infrastructure team to mirror the job.
>    busybox = import <nix/fetchurl.nix> {
> -    url = https://hydra.nixos.org/build/112609103/download/2/busybox;
> -    sha256 = "566a469dac214b31e4abdb0a91d32550bab1be5858d329e1b6074eef05370ca3";
> +    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.armv7l.dist/latest
> +    # from build: https://hydra.nixos.org/build/114203060
> +    url = http://tarballs.nixos.org/stdenv-linux/armv7l/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox;

```suggestion
    url = "http://tarballs.nixos.org/stdenv-linux/armv7l/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox";
```

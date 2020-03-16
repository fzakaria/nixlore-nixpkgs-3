From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Mon, 16 Mar 2020 22:53:17 +0000
Message-ID: <82051.rc393353470@nixpkgs.nixlore.dev>
In-Reply-To: <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev> <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#discussion_r393353470
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/armv6l.nix b/pkgs/stdenv/linux/bootstrap-files/armv6l.nix
> @@ -1,12 +1,18 @@
> [...]
> +  # Note: do not use Hydra as a source URL. Ask a member of the
> +  # infrastructure team to mirror the job.
>    busybox = import <nix/fetchurl.nix> {
> -    url = https://hydra.nixos.org/build/112609441/download/2/busybox;
> -    sha256 = "e6f6aecb675e924a96516f4379445dd2c0ba8b9c438fbfbaa2dc14ccce2802e0";
> +    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.armv6l.dist/latest
> +    # from build: https://hydra.nixos.org/build/114202834
> +    url = http://tarballs.nixos.org/stdenv-linux/armv6l/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox;

```suggestion
    url = "http://tarballs.nixos.org/stdenv-linux/armv6l/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox";
```

From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Mon, 16 Mar 2020 22:53:46 +0000
Message-ID: <82051.rc393353597@nixpkgs.nixlore.dev>
In-Reply-To: <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev> <82051.patch.6b361c3a3119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#discussion_r393353597
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/armv7l.nix b/pkgs/stdenv/linux/bootstrap-files/armv7l.nix
> @@ -1,12 +1,18 @@
> [...]
>    };
> -
>    bootstrapTools = import <nix/fetchurl.nix> {
> -    url = https://hydra.nixos.org/build/112609103/download/1/bootstrap-tools.tar.xz;
> -    sha256 = "79fa2d7722aeb856c7c9b62a3fd64b6d261fd6f6bcbac486f0a2a7d823210550";
> +    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.armv7l.dist/latest
> +    # from build: https://hydra.nixos.org/build/114203060
> +    url = http://tarballs.nixos.org/stdenv-linux/armv7l/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz;

```suggestion
    url = "http://tarballs.nixos.org/stdenv-linux/armv7l/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz";
```

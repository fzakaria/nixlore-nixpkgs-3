From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass "exclude" args to mksquashfs for storage-deficient devices
Date: Sun, 01 Jul 2018 14:13:15 +0000
Message-ID: <42795.rc199350855@nixpkgs.nixlore.dev>
In-Reply-To: <42795.patch.7076f8e48509@nixpkgs.nixlore.dev>
References: <42795@nixpkgs.nixlore.dev> <42795.patch.7076f8e48509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42795#discussion_r199350855
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-squashfs.nix b/nixos/lib/make-squashfs.nix
> @@ -20,6 +20,7 @@ stdenv.mkDerivation {
>  
>        # Generate the squashfs image.
>        mksquashfs nix-path-registration $(cat $closureInfo/store-paths) $out \
> -        -keep-as-directory -all-root -b 1048576 -comp xz -Xdict-size 100%
> +        -keep-as-directory -all-root -b 1048576 -comp xz -Xdict-size 100% \
> +        -wildcards ${stdenv.lib.concatStringsSep " " (map (f: "-e '${f}' ") excludeWildcards)}

There's `lib.escapeShellArg` you can use to handle escaping properly.

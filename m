From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.02.177 -> 2.03.01
Date: Mon, 10 Dec 2018 12:47:55 +0000
Message-ID: <51756.rc240196472@nixpkgs.nixlore.dev>
In-Reply-To: <51756.patch.aed869999310@nixpkgs.nixlore.dev>
References: <51756@nixpkgs.nixlore.dev> <51756.patch.aed869999310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51756#discussion_r240196472
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -82,7 +82,16 @@ stdenv.mkDerivation rec {
> [...]
> -  patches = [ ./fix-bash-completion.patch ];
> +  patches = [
> +    ./fix-bash-completion.patch
> +    # This patch makes grub compatible with the XFS sparse inode
> +    # feature introduced by xfsprogs-4.16.
> +    # to be removed in grub-2.03
> +    (fetchpatch {
> +      url = http://git.savannah.gnu.org/cgit/grub.git/patch/?id=cda0a857dd7a27cd5d621747464bfe71e8727fff;

Doesn't it work as https:// ?

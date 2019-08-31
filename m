From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Sat, 31 Aug 2019 22:49:33 +0000
Message-ID: <66600.rc319738420@nixpkgs.nixlore.dev>
In-Reply-To: <66600.patch.d25bf0495ccf@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.patch.d25bf0495ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r319738420
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  installFlags = "INSTALL_DIR=\${out}/bin";
> +
> +  makeFlags = [ "XZ_SUPPORT=1" ]
> +    ++ stdenv.lib.optional lz4Support "LZ4_SUPPORT=1";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/devttys0/sasquatch";
> +    description = "Set of patches to the standard unsquashfs utility (part of squashfs-tools) that attempts to add support for as many hacked-up vendor-specific SquashFS implementations as possible.";

Please omit period at end of `description`.

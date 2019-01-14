From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zramSwap: allow configure compression algorithm + cleanups
Date: Mon, 14 Jan 2019 17:19:30 +0000
Message-ID: <52991.rc247581036@nixpkgs.nixlore.dev>
In-Reply-To: <52991.patch.34a764ce8734@nixpkgs.nixlore.dev>
References: <52991@nixpkgs.nixlore.dev> <52991.patch.34a764ce8734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52991#discussion_r247581036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -58,12 +91,26 @@ in
> [...]
> +      algorithm = mkOption {
> +        default = "zstd";
> +        example = "lzo";
> +        type = with types; either (enum [ "lzo" "lz4" "zstd" ]) str;
> +        description = ''
> +          Compression algorithm. <literal>lzo</literal> has good compression,
> +          but is slow. <literal>lz4</literal> has bad compression, but is fast.
> +          <literal>zstd</literal> is both good compression and fast (kernel 4.18+).

There could be an assertion generated if the kernel is too old (config.boot.kernelPackages.kernel.version)

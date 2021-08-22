From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 22 Aug 2021 18:00:30 +0000
Message-ID: <85039.rc693536213@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc693528317@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc693528317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r693536213
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  postFixup = ''
> +    # Fix dmidecode and modprobe paths
> +    substituteInPlace $out/bin/ras-mc-ctl \
> +      --replace 'find_prog ("modprobe")  or exit (1)' '"${kmod}/bin/modprobe"'
> +  ''
> +  + lib.optionalString (!stdenv.isAarch64) ''
> +    substituteInPlace $out/bin/ras-mc-ctl \

ah, probably
but dmidecode isn't used on aarch64, so this avoids pulling it into the closure

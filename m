From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: wrap UTF and KOI8R scripts properly
Date: Mon, 14 Dec 2026 23:18:31 +0000
Message-ID: <485982.rc4921754017@nixpkgs.nixlore.dev>
In-Reply-To: <485982.patch.ccc3d2d2dd9e@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev> <485982.patch.ccc3d2d2dd9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982#discussion_r4921754017
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214231831.OKXoT1kLWziCpL2nM31YUTLu-iiMY53uh2xmMwk6AKA@z>

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -94,6 +110,15 @@ stdenv.mkDerivation (finalAttrs: {
>    enableParallelBuilding = true;
>  
>    postInstall = ''
> +    for wrapper in $out/bin/{u,koi8r}xterm; do
> +      patsh -f $wrapper -s ${builtins.storeDir} --path "$HOST_PATH"
> +      substituteInPlace $wrapper \
> +        --replace-fail "XTERM_PROGRAM=xterm" "XTERM_PROGRAM=$out/bin/xterm" \
> +      ${lib.optionalString stdenv.hostPlatform.isLinux ''

This is actually problematic on musl since it will pull glibc in. I think we should specifically patch for isGnu.

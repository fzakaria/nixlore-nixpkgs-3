From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: wrap UTF and KOI8R scripts properly
Date: Tue, 15 Dec 2026 05:04:54 +0000
Message-ID: <485982.rc4924534207@nixpkgs.nixlore.dev>
In-Reply-To: <485982.rc4921754017@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev> <485982.rc4921754017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982#discussion_r4924534207
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

yeah, just noticed that the scripts can operate without `locale` present

From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: set luit path
Date: Wed, 16 Dec 2026 17:43:19 +0000
Message-ID: <601138.rc4950457844@nixpkgs.nixlore.dev>
In-Reply-To: <601138.patch.98c32dda54a1@nixpkgs.nixlore.dev>
References: <601138@nixpkgs.nixlore.dev> <601138.patch.98c32dda54a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601138#discussion_r4950457844
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -74,6 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional enableDecLocator "--enable-dec-locator";
>  
>    env = {
> +    # Configure embeds the path to the host's locale converter.
> +    LUIT = lib.getExe luit;

Maybe setting `"LUIT=${lib.getExe luit}"` in `configureFlags` is cleaner as it touches the configurePhase only.  I assume that would lead to the same result (also not tested).

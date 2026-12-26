From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: enable structuredAttrs
Date: Sat, 26 Dec 2026 14:46:24 +0000
Message-ID: <592610.rc5061097611@nixpkgs.nixlore.dev>
In-Reply-To: <592610.rc4687472796@nixpkgs.nixlore.dev>
References: <592610@nixpkgs.nixlore.dev> <592610.rc4687472796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592610#discussion_r5061097611
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226144624.x3gPFnY2y-7waj2GWkN4jAo03-SdUvQoWk7ui4MpgKw@z>

> diff --git a/pkgs/by-name/bu/busybox/package.nix b/pkgs/by-name/bu/busybox/package.nix
> @@ -197,7 +197,7 @@ stdenv'.mkDerivation (finalAttrs: {
>    '';
>  
>    postConfigure = lib.optionalString (useMusl && stdenv.hostPlatform.libc != "musl") ''
> -    makeFlagsArray+=("CC=${stdenv'.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
> +    makeFlags+=("CC=${stdenv'.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")

Ah, found the comment, now tested with `nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-unknown-linux-gnu` - verified that the CA hash for `busybox` in the closure doesn't change (with separateDebugInfo disabled since that breaks CA).

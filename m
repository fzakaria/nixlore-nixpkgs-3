From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: use in-process zlib reader for faster decompression
Date: Tue, 08 Dec 2026 18:18:02 +0000
Message-ID: <599501.rc4845522954@nixpkgs.nixlore.dev>
In-Reply-To: <599501.patch.837f041068f4@nixpkgs.nixlore.dev>
References: <599501@nixpkgs.nixlore.dev> <599501.patch.837f041068f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599501#discussion_r4845522954
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208181802.CRLbJkg1Mrni9AG916jnMLAyQKt8xlkC8G8C-U9Lvmc@z>

> diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
> @@ -63,11 +68,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ]
> +  ++ lib.optionals withZlib [ zlib ]
>    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libseccomp) [ libseccomp ];
>    nativeCheckInputs = [ libiconv' ]; # for 'iconv' binary; make very sure it matches buildinput libiconv
>  
>    patches = [
>      ./systemwide-man-db-conf.patch
> +    # Preserve unterminated final lines in the zlib reader (man-db!25).

Are gitlab mr commits stable? This one is not merged so it has the potential to be pushed to. On github this can result in the old commit being garbage collected, so we vendor patches that have not been merged yet.

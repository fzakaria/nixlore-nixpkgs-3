From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] man-db: use in-process zlib reader for faster decompression
Date: Tue, 08 Dec 2026 18:20:54 +0000
Message-ID: <599501.rc4845559315@nixpkgs.nixlore.dev>
In-Reply-To: <599501.rc4845522954@nixpkgs.nixlore.dev>
References: <599501@nixpkgs.nixlore.dev> <599501.rc4845522954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599501#discussion_r4845559315
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208182054.Rd_87SeUdzR156VjAL_ychiYiACbEy3i3kzVnhX4_mE@z>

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

Thanks for pointing that out. I didn’t know about that. I’ll vendor the patch.

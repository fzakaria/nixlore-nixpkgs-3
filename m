From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teamviewer: update, fix teamviewerd startup
Date: Mon, 14 Dec 2026 17:47:38 +0000
Message-ID: <602385.rc4917527997@nixpkgs.nixlore.dev>
In-Reply-To: <602385.patch.d6b2d4062a5b@nixpkgs.nixlore.dev>
References: <602385@nixpkgs.nixlore.dev> <602385.patch.d6b2d4062a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602385#discussion_r4917527997
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214174738.XdWnDuCMSlMZCR3mOj5rlPqfBtOI1u8FJc1PcKWUAr0@z>

> diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
> @@ -57,15 +64,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    makeBinaryWrapper
>    ];
>    buildInputs = [
> -    minizip
> +    stdenv.cc.cc.lib
>      icu63
>      nss
> +    # Libraries needed by TeamViewer's bundled Qt (see https://github.com/NixOS/nixpkgs/issues/321333).

Is the reference to #321333 still relevant now that TeamViewer has switched to Qt 6? I think we could simplify this to:

 ```nix
 # Libraries needed by TeamViewer's bundled Qt 6.
 ```

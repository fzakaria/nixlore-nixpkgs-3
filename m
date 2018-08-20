From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Mon, 20 Aug 2018 09:07:56 +0000
Message-ID: <45285.rc211190231@nixpkgs.nixlore.dev>
In-Reply-To: <45285.rc211189423@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev> <45285.rc211189423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#discussion_r211190231
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/makeself/default.nix b/pkgs/applications/misc/makeself/default.nix
> @@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    patchPhase = ''
> +    sed -e "s|/bin/rm|rm|" -i makeself-header.sh

If the patch from the commit applies you can also try `fetchpatch` on the commit `7a465c910bb0b7456866c09d129be388361158ef`

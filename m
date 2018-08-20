From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Mon, 20 Aug 2018 09:05:05 +0000
Message-ID: <45285.rc211189423@nixpkgs.nixlore.dev>
In-Reply-To: <45285.patch.eb84586cad3c@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev> <45285.patch.eb84586cad3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#discussion_r211189423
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

Can you make this a patch instead and put it in `patches = []`, so we can remove it when we update the package?
`patchPhase` must be also renamed to `postPatch` otherwise patches are not applied.

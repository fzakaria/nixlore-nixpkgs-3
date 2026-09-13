From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix runtime crashes
Date: Sun, 13 Sep 2026 19:55:41 +0000
Message-ID: <562609.rc4000707038@nixpkgs.nixlore.dev>
In-Reply-To: <562609.patch.3a7152ed697e@nixpkgs.nixlore.dev>
References: <562609@nixpkgs.nixlore.dev> <562609.patch.3a7152ed697e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562609#discussion_r4000707038
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260913195541.tQEv-WLheK_5l06pDHUVOrv4FQMjRbGCPFUtbqZFKK4@z>

> diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
> @@ -101,117 +102,202 @@ let
> [...]
> +  # cnrsdrvufr2 and the proprietary helpers it starts are not all part of
> +  # the source tree we build above.  In particular, some of them use raw
> +  # execve(2) calls with FHS paths, so libredirect cannot make them work.
> +  # Put the complete driver closure in the FHS environment and provide the
> +  # paths those binaries expect there.
> +  targetPkgs =
> +    fhsPkgs:
> +    let

This let is pointless and makes every package name appear twice. Just write `fhsPkgs.cups` etc. (or use with)

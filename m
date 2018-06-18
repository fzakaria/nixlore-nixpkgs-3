From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork-classic : add 2.12.0
Date: Mon, 18 Jun 2018 09:16:46 +0000
Message-ID: <42151.rc196012195@nixpkgs.nixlore.dev>
In-Reply-To: <42151.patch.a669574a9085@nixpkgs.nixlore.dev>
References: <42151@nixpkgs.nixlore.dev> <42151.patch.a669574a9085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42151#discussion_r196012195
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork-classic/default.nix b/pkgs/applications/networking/ssb/patchwork-classic/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  unpackCmd = ''
> +    ar p "$src" data.tar.xz | tar xJ
> +  '';
> +
> +  buildPhase = ":";

Please set `dontBuild` to true instead.

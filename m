From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ectool: init at 4.9
Date: Sat, 31 Aug 2019 12:12:03 +0000
Message-ID: <66494.rc319722062@nixpkgs.nixlore.dev>
In-Reply-To: <66494.rc319709103@nixpkgs.nixlore.dev>
References: <66494@nixpkgs.nixlore.dev> <66494.rc319709103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66494#discussion_r319722062
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ectool/default.nix b/pkgs/tools/misc/ectool/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";
> +    sha256 = "0xkai65d3z9fivwscbkm7ndcw2p9g794xz8fwdv979w77n5qsdij";
> +  };
> +
> +  buildPhase = ''
> +    make -C util/ectool

I would like to stick to the pattern used in all other coreboot util packages for now, and refactor or merge them later.

From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvb_apps: fix broken package
Date: Sun, 31 May 2020 10:09:57 +0000
Message-ID: <89023.rc432930860@nixpkgs.nixlore.dev>
In-Reply-To: <89023.patch.4c27e20ccfef@nixpkgs.nixlore.dev>
References: <89023@nixpkgs.nixlore.dev> <89023.patch.4c27e20ccfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89023#discussion_r432930860
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dvb-apps/default.nix b/pkgs/applications/video/dvb-apps/default.nix
> @@ -1,14 +1,21 @@
> [...]
> +    url = "https://www.linuxtv.org/hg/dvb-apps/archive/3d43b280298c.tar.bz2";
> +    sha256 = "0mz02mz4j945c53vdwaxrpy6fks19nnn482jhg72pqyppq72z7pk";
>    };
>  
> -  buildInputs = [ perl ];
> +  buildInputs = [ perl pkgsi686Linux.glibc.static ];
> +
> +  patches = [

Please use `fetchpatch` to pull the patches via URL instead of adding them nixpkgs.

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grepcidr: Init at 2.0
Date: Tue, 10 Apr 2018 16:39:41 +0000
Message-ID: <38685.rc180489053@nixpkgs.nixlore.dev>
In-Reply-To: <38685.rc180443958@nixpkgs.nixlore.dev>
References: <38685@nixpkgs.nixlore.dev> <38685.rc180443958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38685#discussion_r180489053
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/grepcidr/default.nix b/pkgs/applications/search/grepcidr/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.pc-tools.net/files/unix/grepcidr-${version}.tar.gz";
> +    sha256 = "1yzpa1nigmmp4hir6377hrkpp0z6jnxgccaw2jbqgydbglvnm231";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp grepcidr $out/bin/

checked the makefile. `installFlags = [ "PREFIX=$(out)" ];` should work.

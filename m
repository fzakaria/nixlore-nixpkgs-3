From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 2.0 -> 2.12.1
Date: Thu, 02 Nov 2017 01:44:30 +0000
Message-ID: <30408.rc148426789@nixpkgs.nixlore.dev>
In-Reply-To: <30408.rc148401350@nixpkgs.nixlore.dev>
References: <30408@nixpkgs.nixlore.dev> <30408.rc148401350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30408#discussion_r148426789
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/criu/default.nix b/pkgs/os-specific/linux/criu/default.nix
> @@ -1,26 +1,27 @@
> [...]
> -    sha256 = "1zqqshslcf503lqip89azp1zz0i8kb7v19b3dyp52izpak62c1z8";
> +    sha256 = "18m0sjgcfvzc86w49fd3kxw145nmrsvc5w7zf42nxdiklmszbr1k";
>    };
>  
>    enableParallelBuilding = true;
>    nativeBuildInputs = [ pkgconfig docbook_xsl ];
> -  buildInputs = [ protobuf protobufc asciidoc xmlto libpaper libnl libcap python ];
> +  buildInputs = [ protobuf protobufc asciidoc xmlto libpaper libnl libcap libnet python git ];

Ah, I see now, I do actually substituteInPlace the git call from Makefile so it's not needed. Will patch that.

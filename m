From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 2.0 -> 2.12.1
Date: Wed, 01 Nov 2017 22:24:13 +0000
Message-ID: <30408.rc148401350@nixpkgs.nixlore.dev>
In-Reply-To: <30408.patch.750f006ca7ee@nixpkgs.nixlore.dev>
References: <30408@nixpkgs.nixlore.dev> <30408.patch.750f006ca7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30408#discussion_r148401350
X-GitHub-Login: rycee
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

As far as I can tell the git here is not actually used, presumably because of the substitution in the patch phase… At least I was able to build it OK without git and
```
nix-store -q --references /nix/store/609y5nypwvwmm48ivj3lq7vrpp3px7fm-criu-2.12.1
```
doesn't show any reference to the git package.

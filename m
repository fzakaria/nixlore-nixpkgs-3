From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 21:49:08 +0000
Message-ID: <46534.rc216834521@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc216768270@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc216768270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216834521
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9513,6 +9513,12 @@ with pkgs;
>      installLocales = config.glibc.locales or false;
>    };
>  
> +  # Provided by libc on Operating Systems that use the Extensible Linker Format.
> +  elf-header =

`libelf` is something else. I bet paxctl could be *re*written against it, but it's not a drop-in replacement. (`libelf` also looks more like the darwin DTrace header.)

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: split a coreutils-full version
Date: Tue, 28 Aug 2018 21:29:51 +0000
Message-ID: <45720.rc213479006@nixpkgs.nixlore.dev>
In-Reply-To: <45720.patch.fd3927ac29fd@nixpkgs.nixlore.dev>
References: <45720@nixpkgs.nixlore.dev> <45720.patch.fd3927ac29fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45720#discussion_r213479006
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1945,11 +1945,8 @@ with pkgs;
> [...]
>  
> -  coreutils = callPackage ../tools/misc/coreutils {
> -    aclSupport = stdenv.isLinux;
> -    attrSupport = stdenv.isLinux;
> -  };
> -
> +  coreutils = callPackage ../tools/misc/coreutils { };
> +  coreutils-full = coreutils.override { minimal = false; };

Would be coreutils-full be part of NixOS?

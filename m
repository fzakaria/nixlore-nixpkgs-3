From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: split a coreutils-full version
Date: Tue, 28 Aug 2018 21:42:50 +0000
Message-ID: <45720.rc213482430@nixpkgs.nixlore.dev>
In-Reply-To: <45720.rc213479006@nixpkgs.nixlore.dev>
References: <45720@nixpkgs.nixlore.dev> <45720.rc213479006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45720#discussion_r213482430
X-GitHub-Login: vcunat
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

Yes, see the `nixos/*` part of the diff: https://github.com/NixOS/nixpkgs/pull/45720/files#diff-dcba170e079cd72958889058d01a4a02R16 ;-)

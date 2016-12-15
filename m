From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Thu, 15 Dec 2016 10:49:12 +0000
Message-ID: <21163.rc92585437@nixpkgs.nixlore.dev>
In-Reply-To: <21163.patch.0deb5563b8b9@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev> <21163.patch.0deb5563b8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#discussion_r92585437
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.0.1.nix b/pkgs/development/compilers/ghc/8.0.1.nix
> @@ -57,6 +74,15 @@ stdenv.mkDerivation rec {
>    stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!stdenv.isDarwin) "--keep-file-symbols";
>  
>    postInstall = ''
> +    # ghci uses mmap with rwx protection at it implements dynamic

Typo: "at it"

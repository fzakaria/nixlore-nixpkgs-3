From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Fri, 16 Dec 2016 21:17:26 +0000
Message-ID: <21163.rc92887608@nixpkgs.nixlore.dev>
In-Reply-To: <21163.patch.0deb5563b8b9@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev> <21163.patch.0deb5563b8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#discussion_r92887608
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.0.1.nix b/pkgs/development/compilers/ghc/8.0.1.nix
> @@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
>    stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!stdenv.isDarwin) "--keep-file-symbols";
>  
>    postInstall = ''
> +    paxmark m $out/lib/${name}/bin/{ghc,haddock}

What will this command do when it's run on a platform other than Linux? Do Macs have `paxmark`? Do all variants of  Linux have it and is it always in `$PATH` like it's assumed here?

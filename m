From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Fri, 16 Dec 2016 23:31:21 +0000
Message-ID: <21163.rc92903718@nixpkgs.nixlore.dev>
In-Reply-To: <21163.rc92887608@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev> <21163.rc92887608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#discussion_r92903718
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.0.1.nix b/pkgs/development/compilers/ghc/8.0.1.nix
> @@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
>    stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!stdenv.isDarwin) "--keep-file-symbols";
>  
>    postInstall = ''
> +    paxmark m $out/lib/${name}/bin/{ghc,haddock}

`paxmark` is defined as a stub function which is overridden by `paxctl`'s setup-hook; on non-linux `paxmark` is a no-op.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Sun, 18 Dec 2016 12:39:17 +0000
Message-ID: <21163.rc92940582@nixpkgs.nixlore.dev>
In-Reply-To: <21163.rc92887608@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev> <21163.rc92887608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#discussion_r92940582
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

Ah, cool. I didn't know that.

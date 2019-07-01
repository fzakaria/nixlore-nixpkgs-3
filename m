From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.34.2 -> 1.35.0
Date: Mon, 01 Jul 2019 08:17:48 +0000
Message-ID: <63099.rc298928031@nixpkgs.nixlore.dev>
In-Reply-To: <63099.rc298713384@nixpkgs.nixlore.dev>
References: <63099@nixpkgs.nixlore.dev> <63099.rc298713384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63099#discussion_r298928031
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binaryBuild.nix b/pkgs/development/compilers/rust/binaryBuild.nix
> @@ -85,7 +75,8 @@ rec {
>        license = [ licenses.mit licenses.asl20 ];
>      };
>  
> -    buildInputs = [ makeWrapper bash ] ++ stdenv.lib.optional stdenv.isDarwin Security;
> +    buildInputs = [ makeWrapper bash ]

@LnL7 also looks suspicious to me. It would only make a difference in a cross-compiled build. We can properly drop it.

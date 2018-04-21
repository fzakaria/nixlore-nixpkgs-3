From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-{unlimited,xt}: fix darwin
Date: Sat, 21 Apr 2018 19:39:02 +0000
Message-ID: <39310.rc183217361@nixpkgs.nixlore.dev>
In-Reply-To: <39310.patch.46425a65ac4d@nixpkgs.nixlore.dev>
References: <39310@nixpkgs.nixlore.dev> <39310.patch.46425a65ac4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39310#discussion_r183217361
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
> @@ -10,13 +10,19 @@ rec {
>    bitcoin-abc  = libsForQt5.callPackage ./bitcoin-abc.nix { boost = boost165; withGui = true; };
>    bitcoind-abc = callPackage ./bitcoin-abc.nix { boost = boost165; withGui = false; };
>  
> -  bitcoin-unlimited  = callPackage ./bitcoin-unlimited.nix { withGui = true; };
> +  bitcoin-unlimited  = callPackage ./bitcoin-unlimited.nix {
> +    inherit (darwin.apple_sdk.frameworks) Foundation ApplicationServices AppKit;

In nix repl I see `darwin.apple_sdk.frameworks.Foundation` why does inheriting not work here?

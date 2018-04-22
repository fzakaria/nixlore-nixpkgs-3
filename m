From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-{unlimited,xt}: fix darwin
Date: Sun, 22 Apr 2018 01:23:31 +0000
Message-ID: <39310.rc183223177@nixpkgs.nixlore.dev>
In-Reply-To: <39310.rc183217361@nixpkgs.nixlore.dev>
References: <39310@nixpkgs.nixlore.dev> <39310.rc183217361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39310#discussion_r183223177
X-GitHub-Login: matthewbauer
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

Actually it's probably not needed for "withGui = false".

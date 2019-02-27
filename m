From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Wed, 27 Feb 2019 18:06:20 +0000
Message-ID: <56281.rc260874379@nixpkgs.nixlore.dev>
In-Reply-To: <56281.rc259940867@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.rc259940867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r260874379
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -44,6 +44,7 @@ rec {
>        then throw "Cannot build fully static binaries on Darwin/macOS"
>        else stdenv'.mkDerivation (args // {
>          NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
> +        separateDebugInfo = false;

Yeah maybe not... I was getting an issue that I thought was due to this but it might have been unrelated.

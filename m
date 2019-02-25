From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Mon, 25 Feb 2019 17:45:12 +0000
Message-ID: <56281.rc259940867@nixpkgs.nixlore.dev>
In-Reply-To: <56281.patch.b5c60800052f@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.patch.b5c60800052f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r259940867
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -44,6 +44,7 @@ rec {
>        then throw "Cannot build fully static binaries on Darwin/macOS"
>        else stdenv'.mkDerivation (args // {
>          NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
> +        separateDebugInfo = false;

This doesn't seem right, why must this be disabled for static adapter?

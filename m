From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/debug.nix overhaul
Date: Tue, 03 Apr 2018 12:06:16 +0000
Message-ID: <38368.rc178800415@nixpkgs.nixlore.dev>
In-Reply-To: <38368.rc178787005@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev> <38368.rc178787005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368#discussion_r178800415
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -33,7 +33,7 @@ let
>    configType = mkOptionType {
>      name = "nixpkgs-config";
>      description = "nixpkgs config";
> -    check = traceValIfNot isConfig;
> +    check = x: if isConfig x then true else lib.traceSeqN 1 x false;

It’s locally `let`-named in the rebased commit.

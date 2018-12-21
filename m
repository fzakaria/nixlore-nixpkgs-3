From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add generic x86_32 support
Date: Fri, 21 Dec 2018 18:46:15 +0000
Message-ID: <52634.rc243661939@nixpkgs.nixlore.dev>
In-Reply-To: <52634.rc243656594@nixpkgs.nixlore.dev>
References: <52634@nixpkgs.nixlore.dev> <52634.rc243656594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52634#discussion_r243661939
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -8,8 +8,12 @@ let abis = lib.mapAttrs (_: abi: builtins.removeAttrs abi [ "assertions" ]) abis
>  
>  rec {
>    patterns = rec {
> +    isi386         = { cpu = cpuTypes.i386; };

I don't.  I put them in to be symmetric with `isi686`.

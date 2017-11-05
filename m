From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cc-wrapper: Fix bug if dynamicLinker not found
Date: Sun, 05 Nov 2017 22:59:14 +0000
Message-ID: <31209.rc148974336@nixpkgs.nixlore.dev>
In-Reply-To: <31209.rc148960782@nixpkgs.nixlore.dev>
References: <31209@nixpkgs.nixlore.dev> <31209.rc148960782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31209#discussion_r148974336
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -296,7 +296,9 @@ stdenv.mkDerivation {
>            echo ${libc_lib}/lib/32/ld-linux.so.2 > $out/nix-support/dynamic-linker-m32
>          fi
>  
> -        local ldflagsBefore=(-dynamic-linker "$dynamicLinker")
> +     if [ -n "''${dynamicLinker:-}" ]; then

You're right, I missed the indentation. Pushing a revised patch now

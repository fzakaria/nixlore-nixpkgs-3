From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 01:57:22 +0000
Message-ID: <84122.rc405214166@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405214166
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/qemu-flags.nix b/nixos/lib/qemu-flags.nix
> @@ -1,20 +1,20 @@
> [...]
> 
> -  qemuSerialDevice = if pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64 then "ttyS0"
> -        else if pkgs.stdenv.isAarch32 || pkgs.stdenv.isAarch64 then "ttyAMA0"
> -        else throw "Unknown QEMU serial device for system '${pkgs.stdenv.hostPlatform.system}'";
> +  qemuSerialDevice =
> +    if pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64 then "ttyS0"
> +    else if pkgs.stdenv.isAarch32 || pkgs.stdenv.isAarch64 then "ttyAMA0"
> +    else throw "Unknown QEMU serial device for system '${pkgs.stdenv.hostPlatform.system}'";

This actually intended behavior. But looking at the input which put `if` inline with key value, I highlight this to have others' comment

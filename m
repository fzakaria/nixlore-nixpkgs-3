From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rust: 1.22.1 -> 1.24.0
Date: Mon, 19 Feb 2018 21:32:02 +0000
Message-ID: <35030.rc169175254@nixpkgs.nixlore.dev>
In-Reply-To: <35030.patch.608e1811fc7a@nixpkgs.nixlore.dev>
References: <35030@nixpkgs.nixlore.dev> <35030.patch.608e1811fc7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35030#discussion_r169175254
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -72,6 +72,8 @@ stdenv.mkDerivation {
>    passthru.target = target;
>  
>    postPatch = ''
> +    patchShebangs src/etc

Hopefully that fixes the problem on aarch64.  Build is still going on.

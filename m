From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: unstable-2019-10-30 -> unstable-2020-01-09
Date: Thu, 09 Jan 2020 17:23:30 +0000
Message-ID: <77380.rc364865926@nixpkgs.nixlore.dev>
In-Reply-To: <77380.rc364849796@nixpkgs.nixlore.dev>
References: <77380@nixpkgs.nixlore.dev> <77380.rc364849796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77380#discussion_r364865926
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -27,19 +27,19 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  cargoSha256 = "1daff4plh7hwclfp21hkx4fiflh9r80y2c7k2sd3zm4lmpy0jpfz";
> +  cargoSha256 = "0k7l0zhk2vzf4nlwv4xr207irqib2dqjxfdjk1fprff84c4kblx8";
>    doCheck = false;
>  
>    BUILD_REV_COUNT = src.revCount or 1;
>    RUN_TIME_CLOSURE = pkgs.callPackage ./runtime.nix {};
>  
>    nativeBuildInputs = with pkgs; [ nix direnv which ];

`nativeBuildInputs` is useful to distinguish between platforms w.r.t cross-compiling. Do we execute `nix` or `direnv` during build? The build might also work without `which`.

Does `lorri` rely on `nix` and `direnv` being available during runtime? Or is it only `nix`? It might be sufficient to have it available in the systemd service path - in interactive shells `nix` should already be available in `$PATH`.

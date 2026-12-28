From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: 2026.3 -> 2026.4
Date: Mon, 28 Dec 2026 15:10:59 +0000
Message-ID: <607433.rc5075437124@nixpkgs.nixlore.dev>
In-Reply-To: <607433.patch.34bd758e55ec@nixpkgs.nixlore.dev>
References: <607433@nixpkgs.nixlore.dev> <607433.patch.34bd758e55ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607433#discussion_r5075437124
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smlnj/package.nix b/pkgs/by-name/sm/smlnj/package.nix
> @@ -96,19 +96,26 @@ stdenv.mkDerivation {
>    versionCheckProgramArg = "@SMLversion";
>    doInstallCheck = true;
>  
> -  passthru.llvm = llvm;
> +  passthru = {
> +    updateScript = nix-update-script { };

`nix-update-script` doesn't work for packages with architecture-specific hashes, so this won't end up working for r-ryantm updates. I've dealt with this before with a different package I maintain `docker-sbx` -- its `update.sh` might provide some inspiration.

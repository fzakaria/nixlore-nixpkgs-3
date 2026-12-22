From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua-unstable: 0.20.0-dev.2 -> 0.20.0-dev.3
Date: Tue, 22 Dec 2026 21:10:41 +0000
Message-ID: <604640.rc5023968454@nixpkgs.nixlore.dev>
In-Reply-To: <604640.patch.9cc34c0e0f85@nixpkgs.nixlore.dev>
References: <604640@nixpkgs.nixlore.dev> <604640.patch.9cc34c0e0f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604640#discussion_r5023968454
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222211041.JeckG6TfSHe9b_hCL88a3EqUCfWNiQxMuSB1AUTpl70@z>

> diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
> @@ -83,6 +85,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
>  
> +  env = {
> +    LANG = "en_US.UTF-8";

If this is required, please put a comment, as there is currently no obvious indication for why this might be needed.

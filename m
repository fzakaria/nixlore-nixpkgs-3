From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.snap-server: patch for network >= 3.0
Date: Thu, 19 Dec 2019 07:48:20 +0000
Message-ID: <75882.rc359723848@nixpkgs.nixlore.dev>
In-Reply-To: <75882.patch.f8a4352aec46@nixpkgs.nixlore.dev>
References: <75882@nixpkgs.nixlore.dev> <75882.patch.f8a4352aec46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75882#discussion_r359723848
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1327,4 +1327,17 @@ self: super: {
>    haskell-lsp_0_18_0_0 = super.haskell-lsp_0_18_0_0.override { haskell-lsp-types = self.haskell-lsp-types_0_18_0_0; };
>    lsp-test_0_8_2_0 = (dontCheck super.lsp-test_0_8_2_0).override { haskell-lsp = self.haskell-lsp_0_18_0_0; };
>  
> +  # apply patches from https://github.com/snapframework/snap-server/pull/126
> +  # manually until they are accepted upstream
> +  snap-server = overrideCabal super.snap-server (drv: {
> +    patches = [(pkgs.fetchpatch {

meaningful messages please
```suggestion
    # allow compilation with network>=3
    patches = [(pkgs.fetchpatch {
```

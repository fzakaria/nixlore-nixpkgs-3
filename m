From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.glpk-hs: fix for ghc-8.6
Date: Sun, 22 Dec 2019 13:33:30 +0000
Message-ID: <64895.rc360705845@nixpkgs.nixlore.dev>
In-Reply-To: <64895.rc360674173@nixpkgs.nixlore.dev>
References: <64895@nixpkgs.nixlore.dev> <64895.rc360674173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64895#discussion_r360705845
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1327,4 +1327,9 @@ self: super: {
>    haskell-lsp_0_18_0_0 = super.haskell-lsp_0_18_0_0.override { haskell-lsp-types = self.haskell-lsp-types_0_18_0_0; };
>    lsp-test_0_8_2_0 = (dontCheck super.lsp-test_0_8_2_0).override { haskell-lsp = self.haskell-lsp_0_18_0_0; };
>  
> +  # https://github.com/jyp/glpk-hs/pull/11
> +  # patch is the above PR with conflicts resolved
> +  glpk-hs = assert super.glpk-hs.version == "0.7"; 
> +    appendPatch super.glpk-hs ./patches/glpk-hs-ghc86.patch;

@pschuprikov Could you send the patch in this PR as a PR to upstream?

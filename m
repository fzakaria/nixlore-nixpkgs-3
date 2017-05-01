From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tasty-discover: bootstrap itself using an untested build
Date: Mon, 01 May 2017 14:27:22 +0000
Message-ID: <25389.rc114131125@nixpkgs.nixlore.dev>
In-Reply-To: <25389.patch.14244d0f33fc@nixpkgs.nixlore.dev>
References: <25389@nixpkgs.nixlore.dev> <25389.patch.14244d0f33fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25389#discussion_r114131125
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -494,6 +494,7 @@ self: super: {
>  
>    # Depends on itself for testing
>    doctest-discover = addBuildTool super.doctest-discover (dontCheck super.doctest-discover);
> +  tasty-discover = addBuildTool super.tasty-discover (dontCheck super.tasty-discover);

does it also depend on itself for testing?

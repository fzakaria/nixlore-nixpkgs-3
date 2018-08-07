From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Tue, 07 Aug 2018 15:52:16 +0000
Message-ID: <44621.rc208286859@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208273203@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208273203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r208286859
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -9,13 +9,13 @@
>  }:
>  
>  let
> -  sdClosureInfo = pkgs.closureInfo { rootPaths = storePaths; };
> +  sdClosureInfo = pkgs.buildPackages.closureInfo { rootPaths = storePaths; };

@dezgeg Ah, so I should take these inputs in the file's argument list and list them under `nativeBuildInputs` rather than maintaining the `with pkgs;` that was used before, right? TBH, I'm fairly confident I didn't need to add `.buildPackages` here....

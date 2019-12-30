From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add vscodeWithConfiguration, vscodeExts2nix, vscodeEnv
Date: Mon, 30 Dec 2019 00:34:26 +0000
Message-ID: <76624.rc361881487@nixpkgs.nixlore.dev>
In-Reply-To: <76624.rc361863700@nixpkgs.nixlore.dev>
References: <76624@nixpkgs.nixlore.dev> <76624.rc361863700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76624#discussion_r361881487
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscodeWithConfiguration.nix b/pkgs/misc/vscode-extensions/vscodeWithConfiguration.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +let
> +  nixExtsDrvs = extensionsFromVscodeMarketplace nixExtensions;
> +  mutExtsDrvs = extensionsFromVscodeMarketplace mutableExtensions;
> +
> +  #removed not defined extensions
> +  rmExtensions =  lib.optionalString (nixExtensions++mutableExtensions != []) ''
> +    find ${vscodeExtsFolderName} -mindepth 1 -maxdepth 1 ${lib.concatMapStringsSep " " (e : ''! -iname ${e.publisher}.${e.name}'') (nixExtensions++mutableExtensions)} -exec sudo rm -rf {} \;

yes I don't like it too, any better idea for syncing the extensions folder (we need to be consistent with the nix expression when vscode starts) ?

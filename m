From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add vscodeWithConfiguration, vscodeExts2nix, vscodeEnv
Date: Sun, 29 Dec 2019 17:49:25 +0000
Message-ID: <76624.rc361863881@nixpkgs.nixlore.dev>
In-Reply-To: <76624.patch.7fc2b2ad7e30@nixpkgs.nixlore.dev>
References: <76624@nixpkgs.nixlore.dev> <76624.patch.7fc2b2ad7e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76624#discussion_r361863881
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscodeWithConfiguration.nix b/pkgs/misc/vscode-extensions/vscodeWithConfiguration.nix
> @@ -0,0 +1,39 @@
> [...]
> +  rmExtensions =  lib.optionalString (nixExtensions++mutableExtensions != []) ''
> +    find ${vscodeExtsFolderName} -mindepth 1 -maxdepth 1 ${lib.concatMapStringsSep " " (e : ''! -iname ${e.publisher}.${e.name}'') (nixExtensions++mutableExtensions)} -exec sudo rm -rf {} \;
> +  '';
> +  #copy mutable extension out of the nix store
> +  cpExtensions = ''
> +    ${lib.concatMapStringsSep "\n" (e : ''ln -sfn ${e}/share/vscode/extensions/* ${vscodeExtsFolderName}/'') nixExtsDrvs}
> +    ${lib.concatMapStringsSep "\n" (e : ''
> +      cp -a ${e}/share/vscode/extensions/${e.vscodeExtUniqueId} ${vscodeExtsFolderName}/${e.vscodeExtUniqueId}-${(lib.findSingle (ext: ''${ext.publisher}.${ext.name}'' == e.vscodeExtUniqueId) "" "m" mutableExtensions ).version}

`cp -a` keeps the directory permissions the same, so the extension directory wouldn't be mutable no? The extension directory permissions for me are 555 (`dr-xr-xr-x`).

From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: fix insiders build
Date: Wed, 12 Feb 2020 22:18:18 +0000
Message-ID: <71251.rc378545649@nixpkgs.nixlore.dev>
In-Reply-To: <71251.rc377972428@nixpkgs.nixlore.dev>
References: <71251@nixpkgs.nixlore.dev> <71251.rc377972428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71251#discussion_r378545649
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-utils.nix b/pkgs/misc/vscode-extensions/vscode-utils.nix
> @@ -28,12 +24,12 @@ let
> [...]
> -    name = namePrefix + name;
> +    name = "vscode-extension-${name}";
>  
>      inherit vscodeExtUniqueId;
>      inherit configurePhase buildPhase dontPatchELF dontStrip;
>  
> -    installPrefix = "share/${extendedPkgName}/extensions/${vscodeExtUniqueId}";
> +    installPrefix = "${vscodeExtUniqueId}";

 > Insiders versions of VSCode need their extensions to be in an appropriately named directory.

I'm not sure to quite understand in what regards the current PR changes that and what exactly is the distinction in terms of extension location?

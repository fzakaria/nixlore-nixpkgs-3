From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: fix insiders build
Date: Wed, 12 Feb 2020 00:03:44 +0000
Message-ID: <71251.rc377972428@nixpkgs.nixlore.dev>
In-Reply-To: <71251.patch.bb24fafbfad0@nixpkgs.nixlore.dev>
References: <71251@nixpkgs.nixlore.dev> <71251.patch.bb24fafbfad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71251#discussion_r377972428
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

What bothers me is that now, an extension no longer stand as a standard package which could simply be installed in an environment using nix-env. It this really a use case, I'm not sure.

In case we want to treat those extensions as standalone packages, stuff like this really should end up under the lfs share folder and the namespace under share being fairly unique. It was the approach taken by *vim plugins* which I initially took inspiration from.

It might even end up being required by *licenses* to expose the source code / files when installing `vscode-with-extensions`/`vscodium-with-extensions`/etc (is it?).

How about instead just outputting those under something more straigtforward such as: `share/vscode/extensions/${vscodeExtUniqueId}` regardless of the wrapped executable? This is what has been suggested in #76494.

Note that this is **not a strong opinion**. Anyone else interested in providing more insight?

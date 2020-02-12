From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: fix insiders build
Date: Wed, 12 Feb 2020 10:54:25 +0000
Message-ID: <71251.rc378177108@nixpkgs.nixlore.dev>
In-Reply-To: <71251.rc377972428@nixpkgs.nixlore.dev>
References: <71251@nixpkgs.nixlore.dev> <71251.rc377972428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71251#discussion_r378177108
X-GitHub-Login: ghost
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

That's a very good point! However that isn't a perfect solution, since Insiders versions of VSCode need their extensions to be in an appropriately named directory.
I wonder how many people actually use Nix-managed extensions but do not use them via vscode-with-extensions, but I agree that it's good to support it on principle.
My suggestion is that we have the extension derivations like they are now, and provide versions of them that have been symlinked to the appropriate place that people can use. This means the path could be varied depending on whether they use an Insiders version or not.

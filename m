From: "qqvoil" <qqvoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshot: fix clipboard wipe and notification on cancelled selection
Date: Thu, 31 Dec 2026 01:10:29 +0000
Message-ID: <580220.rc5104795754@nixpkgs.nixlore.dev>
In-Reply-To: <580220.rc5084209867@nixpkgs.nixlore.dev>
References: <580220@nixpkgs.nixlore.dev> <580220.rc5084209867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580220#discussion_r5104795754
X-GitHub-Login: qqvoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshot/package.nix b/pkgs/by-name/hy/hyprshot/package.nix
> @@ -24,6 +25,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-9taTmV357cWglMGuN3NLq3bfNneFthwV6y+Ml4qEeHA=";
>    };
>  
> +  patches = [
> +    # Fix clipboard wipe and false notification on cancelled selection
> +    # https://github.com/Gustash/Hyprshot/pull/156

Done, vendored the patch directly into `pkgs/by-name/hy/hyprshot/fix-cancel-clipboard-wipe.patch` and removed `fetchpatch`

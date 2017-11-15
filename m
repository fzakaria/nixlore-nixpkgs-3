From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 2.9.3 -> 3.0.2
Date: Wed, 15 Nov 2017 10:34:50 +0000
Message-ID: <31470.rc151088912@nixpkgs.nixlore.dev>
In-Reply-To: <31470.rc150386427@nixpkgs.nixlore.dev>
References: <31470@nixpkgs.nixlore.dev> <31470.rc150386427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31470#discussion_r151088912
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -35,21 +35,23 @@ python2Packages.buildPythonApplication rec {
> [...]
>    '';
>  
>    postInstall = ''
>      # Despite setting usr_share above, these files are installed under
>      # $out/nix ...
> -    mv $out/lib/python2.7/site-packages/nix/store"/"*/share $out
> -    rm -rf $out/lib/python2.7/site-packages/nix
> +    mv $out/lib/python3.6/site-packages/nix/store"/"*/share $out

I've changed it

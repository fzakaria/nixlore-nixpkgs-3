From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 2.9.3 -> 3.0.2
Date: Sat, 11 Nov 2017 15:48:28 +0000
Message-ID: <31470.rc150386427@nixpkgs.nixlore.dev>
In-Reply-To: <31470.patch.1b85d87bba60@nixpkgs.nixlore.dev>
References: <31470@nixpkgs.nixlore.dev> <31470.patch.1b85d87bba60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31470#discussion_r150386427
X-GitHub-Login: FRidh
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

${python.sitePackages}

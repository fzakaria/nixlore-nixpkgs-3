From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update FOSS EDA tools again
Date: Tue, 20 Aug 2019 17:55:16 +0000
Message-ID: <67022.rc315824920@nixpkgs.nixlore.dev>
In-Reply-To: <67022.rc315788033@nixpkgs.nixlore.dev>
References: <67022@nixpkgs.nixlore.dev> <67022.rc315788033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67022#discussion_r315824920
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
> @@ -62,13 +46,13 @@ stdenv.mkDerivation rec {
>        --replace 'git log -1 --format=%h' 'echo ${substring 0 11 src.rev}'
>    '';
>  
> -  meta = with stdenv.lib; {
> +  dontWrapQtApps = !enableGui;

All the binaries use Qt when the GUI is enabled (even `nextpnr-generic --gui` pops up an error box), so I think this should be fine.

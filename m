From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: More common updater script implementations
Date: Mon, 09 Jan 2017 14:01:11 +0000
Message-ID: <21766.rc95159421@nixpkgs.nixlore.dev>
In-Reply-To: <21766.patch.c8c7bf179c8d@nixpkgs.nixlore.dev>
References: <21766@nixpkgs.nixlore.dev> <21766.patch.c8c7bf179c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21766#discussion_r95159421
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -130,11 +129,8 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>    };
>  
> -  passthru.updateScript = import ./../../browsers/firefox/update.nix {
> -    name = "thunderbird";
> -    sourceSectionRegex = ".";
> -    basePath = "pkgs/applications/networking/mailreaders/thunderbird";
> +  passthru.updateScript = callPackage ./../../browsers/firefox/update.nix {

This is an abuse of `callPackage`. `update.nix` is not a package...

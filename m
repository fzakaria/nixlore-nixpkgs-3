From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: More common updater script implementations
Date: Mon, 09 Jan 2017 14:26:11 +0000
Message-ID: <21766.rc95163781@nixpkgs.nixlore.dev>
In-Reply-To: <21766.rc95159421@nixpkgs.nixlore.dev>
References: <21766@nixpkgs.nixlore.dev> <21766.rc95159421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21766#discussion_r95163781
X-GitHub-Login: dezgeg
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

Should we have the same thing under a different name? It's quite painful to duplicate the list of upgrade script dependencies four times.

From: "TvoroG" <TvoroG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: init at 2016-09-12
Date: Mon, 19 Sep 2016 19:46:45 +0000
Message-ID: <18751.rc79473243@nixpkgs.nixlore.dev>
In-Reply-To: <18751.rc79467296@nixpkgs.nixlore.dev>
References: <18751@nixpkgs.nixlore.dev> <18751.rc79467296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18751#discussion_r79473243
X-GitHub-Login: TvoroG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/rtlwifi_new-firmware/default.nix b/pkgs/os-specific/linux/firmware/rtlwifi_new-firmware/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +with lib;
> +
> +stdenv.mkDerivation {
> +  name = "rtlwifi_new-firmware-${linuxPackages.rtlwifi_new.version}";
> +  inherit (linuxPackages.rtlwifi_new) src;
> +
> +  phases = [ "unpackPhase" "installPhase" ];

I just want to copy firmware files from repository to nix store without building phase. What the best way to achieve it?

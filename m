From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd-firmware: 1.43_4 -> 1.43_5
Date: Sat, 09 Nov 2019 10:28:55 +0000
Message-ID: <72804.rc344438374@nixpkgs.nixlore.dev>
In-Reply-To: <72804.rc344437875@nixpkgs.nixlore.dev>
References: <72804@nixpkgs.nixlore.dev> <72804.rc344437875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72804#discussion_r344438374
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/facetimehd-firmware/default.nix b/pkgs/os-specific/linux/firmware/facetimehd-firmware/default.nix
> @@ -2,16 +2,16 @@
> [...]
>    # and https://github.com/patjak/bcwc_pcie/blob/5a7083bd98b38ef3bd223f7ee531d58f4fb0fe7c/firmware/Makefile#L3-L9
>    # and https://github.com/patjak/bcwc_pcie/blob/5a7083bd98b38ef3bd223f7ee531d58f4fb0fe7c/firmware/extract-firmware.sh
>  
>    # From the Makefile:
> -  dmgUrl = "https://support.apple.com/downloads/DL1877/en_US/osxupd10.11.5.dmg";
> -  dmgRange = "205261917-208085450"; # the whole download is 1.3GB, this cuts it down to 2MB
> +  dmgUrl = "https://updates.cdn-apple.com/2019/cert/041-88431-20191011-e7ee7d98-2878-4cd9-bc0a-d98b3a1e24b1/OSXUpd10.11.5.dmg";
> +  dmgRange = "204909802-207733123"; # the whole download is 1.3GB, this cuts it down to 2MB

Basically the idea is that you find xz streams and offsets of these inside dmg file and then get files inside these streams and find a matching one. For end range I did bissection based on if I get required file from stream or not

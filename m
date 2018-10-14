From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: Fix daemon config not being found
Date: Sun, 14 Oct 2018 18:14:47 +0000
Message-ID: <48427.rc225002874@nixpkgs.nixlore.dev>
In-Reply-To: <48427.rc225002708@nixpkgs.nixlore.dev>
References: <48427@nixpkgs.nixlore.dev> <48427.rc225002708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48427#discussion_r225002874
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -46,6 +46,11 @@ in stdenv.mkDerivation {
>  
>      patchShebangs .
>      substituteInPlace data/installed-tests/fwupdmgr.test.in --subst-var-by installedtestsdir "$installedTests/share/installed-tests/fwupd"
> +
> +    # /etc/daemon.conf
> +    substituteInPlace meson.build --replace \

I also just realized that there's a patch touching the config file already: https://github.com/NixOS/nixpkgs/blob/4207f01f27fb6f3ba22c4720d529812601ad87f1/pkgs/os-specific/linux/firmware/fwupd/fix-paths.patch#L12-L17

I'll investigate further later

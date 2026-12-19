From: "alsaghir" <alsaghir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: fix Wayland app_id by setting sys.argv[0]
Date: Sat, 19 Dec 2026 21:50:14 +0000
Message-ID: <604805.rc4990104349@nixpkgs.nixlore.dev>
In-Reply-To: <604805.rc4990044967@nixpkgs.nixlore.dev>
References: <604805@nixpkgs.nixlore.dev> <604805.rc4990044967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604805#discussion_r4990104349
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219215014.Vm8Ziycw1micYmDEg_e8ADAFPTOLThqSj0f4GTwALwo@z>

> diff --git a/pkgs/by-name/vi/virt-manager/package.nix b/pkgs/by-name/vi/virt-manager/package.nix
> @@ -81,12 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    postInstall = ''
> -    if ! grep -q StartupWMClass= "$out/share/applications/virt-manager.desktop"; then
> -        echo "StartupWMClass=.virt-manager-wrapped" >> "$out/share/applications/virt-manager.desktop"
> -    else
> -        echo "error: upstream desktop file already contains StartupWMClass=, please update Nix expr" >&2
> -        exit 1

Is this upstream ? no it is not. I believe it is nixpkgs specific. Same reason I believe [pkgs/development/interpreters/python/wrap-python.nix](https://github.com/NixOS/nixpkgs/blob/2c989b841d3c0a6b63504faa28c0abede76ab433/pkgs/development/interpreters/python/wrap-python.nix#L52) injects sys.argv[0].  so it breaks here because `wrapGAppsHook4` renames it to `.virt-manager-wrapped`.

`$out/bin/virt-manager` is generated at build time by Meson rather than being a source file, so `substituteInPlace` in `postInstall` keeps this nixpkgs-only wrapper fix minimal without carrying a separate patch file to maintain across updates. Happy to switch to a patch on `virtManager/virtmanager.py` if preferred though.

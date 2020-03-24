From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 20:06:22 +0000
Message-ID: <83234.rc397428161@nixpkgs.nixlore.dev>
In-Reply-To: <83234.rc397395798@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.rc397395798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397428161
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -138,10 +138,43 @@ in buildFHSUserEnv {
> [...]
> +      "vsim" "vlog" "vlib"
> +    ];
> +  in ''
> +    mkdir -p $out/share/applications $out/share/icons/128x128
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications
> +    ln -s ${quartus}/licenses/images/dc_quartus_panel_logo.png $out/share/icons/128x128/quartus.png
> +
> +    mkdir -p $out/quartus/bin $out/quartus/sopc_builder/bin $out/modelsim_ase/bin

Sure, that could definitely use some clean-up - I'll give that a go tomorrow. It was a deliberate choice to have both them and the links in `$out/bin` though - here is my reasoning:

Normally, quartus binaries get installed as `$QUARTUS_INSTALL_DIR/quartus/bin/...` (ans similarly for `modelsim_ase` and `quartus/sopc_builder`). So, some users might expect them to be in these relative directories instead of all in `$out/bin`. The way it is done now means that users can still use the same scripts for a normal quartus install and a nix build (just pointing `$QUARTUS_INSTALL_DIR` to the nix result). If we only keep the ones in `$out/bin` they will have to change their scripts to either look for these binaries in different places.

On the other hand, if we don't link to them from `$out/bin`, users installing quartus with `home-manager` or `nix-env` will not find the binaries on their `$PATH` as expected.

Does that seem a compelling enough use-case to keep both?

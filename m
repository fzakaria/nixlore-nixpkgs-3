From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Wed, 25 Mar 2020 07:45:28 +0000
Message-ID: <83234.rc397658388@nixpkgs.nixlore.dev>
In-Reply-To: <83234.rc397395798@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.rc397395798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397658388
X-GitHub-Login: doronbehar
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

> Normally, quartus binaries get installed as $QUARTUS_INSTALL_DIR/quartus/bin/... (ans similarly for modelsim_ase and quartus/sopc_builder) ...
> ...
> Does that seem a compelling enough use-case to keep both?

I guess so. Just for the record, it's not possible to run these executables without the wrapper right?

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 19:07:22 +0000
Message-ID: <83234.rc397395798@nixpkgs.nixlore.dev>
In-Reply-To: <83234.patch.088b7d4a7ab6@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.patch.088b7d4a7ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397395798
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

Thank you @kwohlfahrt for accepting some of my changes. Personally, what I don't like most in the current way the executables are "installed" is that you create these directories. I can imagine myself a better way to integrate some the executables' names in a nix data type which will integrate nicely to the shell script, but I'm not experienced enough in nix to do it myself. Do you think you could write a shell script that would use something like this:

```nix
let
  executables = {
    quartus = {
      sharedPath = "quartus/bin";
      commands = (map (c: "quartus_${c}") [
        "asm" "cdb" "cpf" "drc" "eda" "fit" "jbcc" "jli" "map" "pgm" "pow"
        "sh" "si" "sim" "sta" "stp" "tan"
      ]) ++ [ "quartus/bin/quartus" ];
    };
    qsys = {
      sharedPath = "quartus/sopc_builder/bin";
	  commands = map (c: "qsys-${c}") [
	    "generate" "edit" "script"
      ];
	};
	modelsim = {
      sharedPath = "modelsim_ase/bin";
      commands = map (c: "${c}") [
        "vsim" "vlog" "vlib"
      ];
    };
  };
in


```
Perhaps?

This will also remove the need to link the directory at the end as well.

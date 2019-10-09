From: "SnVIZQ" <SnVIZQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad 5 Simulator Fails to run
Date: Wed, 09 Oct 2019 07:16:48 +0000
Message-ID: <63798.c539872139@nixpkgs.nixlore.dev>
In-Reply-To: <63798@nixpkgs.nixlore.dev>
References: <63798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63798#issuecomment-539872139
X-GitHub-Login: SnVIZQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this overlay to get ngspice simulator working in kicad:

[kicad.nix.txt](https://github.com/NixOS/nixpkgs/files/3705901/kicad.nix.txt)

Which requires following patch to kicad:

[kicad-ngspice.patch.txt](https://github.com/NixOS/nixpkgs/files/3705906/kicad-ngspice.patch.txt)

and using `kicad-stable` in `environment.systemPackages` list in my `configuration.nix`.

I am not sure if following two are required, but adding them for completeness (they enable open-mp):

[ngspice.nix.txt](https://github.com/NixOS/nixpkgs/files/3705923/ngspice.nix.txt)
[libngspice.nix.txt](https://github.com/NixOS/nixpkgs/files/3705925/libngspice.nix.txt)

With these overlays and  the patch to kicad, I'm able to use ngspice simulator in kicad (as well as seeing 3D models, but that might have been resolved in original kicad/default.nix file already). Maybe it's not ideal solution but it seems working fine.

Hope that helps.

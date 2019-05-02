From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msr-tools: nixos module to avoid CPU throttling
Date: Thu, 02 May 2019 02:22:39 +0000
Message-ID: <29764.rc280275450@nixpkgs.nixlore.dev>
In-Reply-To: <29764.patch.de41626f6cb0@nixpkgs.nixlore.dev>
References: <29764@nixpkgs.nixlore.dev> <29764.patch.de41626f6cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29764#discussion_r280275450
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-peg.nix b/nixos/modules/hardware/cpu/intel-peg.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +let
> +  cfg = config.hardware.cpu.intel.pegCpu;
> +
> +  machineConfigs = {
> +    dell_latitude_e6x00 = {
> +      link = "https://wiki.archlinux.org/index.php/Dell_Latitude_E6x00";
> +      read = "44:32 0xCE";

Maybe you could explain (or at least link to something that explains) how to figure out which values to use for a particular machine.

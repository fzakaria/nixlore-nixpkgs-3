From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Tue, 14 Aug 2018 05:12:16 +0000
Message-ID: <44923.rc209830437@nixpkgs.nixlore.dev>
In-Reply-To: <44923.rc209674116@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.rc209674116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r209830437
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
> +        default = null;
> +        description = "The index of this cooling device";
> +      };
> +
> +      Type = mkOption {
> +        type = string;
> +        description = ''
> +          The type of cooling device.

It's a little bit complicated. From my understanding we have:

- `ThermalZones.Type`: The type of a thermal zone, this is basically the "name" of this zone and I'm not sure if it actually refers to any system capabilities.
- `TripPoint.SensorType`: The sensor used to detect the temperature of this thermal zone. This refers to a sensor under `/sys/class/thermal` so an example could be `x86_pkg_temp`. This can also refer to a sensor defined in the `<ThermalSensors>` section.
- `CoolingDevices.Type`: The identifier of the driver to use to cool this thermal zone. Some of these can be found under `/sys/class/thermal` but some of them seem to be kernel drivers that do not appear under that path. Examples include: `rapl_controller`, `intel_pstate`, `intel_powerclamp`, `cpufreq` and `Processor`

I'll try to get some clearer information about how to get a list of possible values and see if I can extend the documentation for each of those types.

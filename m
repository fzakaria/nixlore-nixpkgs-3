From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-command-configure: init at 4.2.0 with module
Date: Sun, 12 Apr 2020 14:16:55 +0000
Message-ID: <84926.rc407204449@nixpkgs.nixlore.dev>
In-Reply-To: <84926.patch.1a15216f6c65@nixpkgs.nixlore.dev>
References: <84926@nixpkgs.nixlore.dev> <84926.patch.1a15216f6c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84926#discussion_r407204449
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/dell-command-configure.nix b/nixos/modules/hardware/dell-command-configure.nix
> @@ -0,0 +1,66 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf config.hardware.dellCommandConfigure.enable {
> +    environment.systemPackages = [ pkgs.dell-command-configure ];
> +
> +    system.activationScripts.dellCommandConfigure =
> +      ''

hum I believe activationScript should be avoided as it can easily break things . Also the script creates states as the folders won't be removed afterwards
I am no systemd expert but greping nixpkgs, it can create folders in a way that's more fit.
```
        RuntimeDirectoryPreserve = "yes";
        LogsDirectory = subDirs [ "qemu" ];
        RuntimeDirectory = subDirs [ "nix-emulators" "nix-helpers" "nix-ovmf" ];
        StateDirectory = subDirs [ "dnsmasq" ];
```

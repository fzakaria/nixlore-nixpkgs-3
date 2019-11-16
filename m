From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS RPi4 after reloading new config would still keep things from the installer config
Date: Sat, 16 Nov 2019 20:28:54 +0000
Message-ID: <73487.c554671486@nixpkgs.nixlore.dev>
In-Reply-To: <73487@nixpkgs.nixlore.dev>
References: <73487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73487#issuecomment-554671486
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got SSH working AND config reload working with 

```nix
{
	sdImage.populateFirmwareCommands = ''
		${config.system.build.installBootLoader} ${config.system.build.toplevel} -d ./
	'';
	sdImage.populateRootCommands = ''
		mkdir -p ./files/var/empty
	'';

	fileSystems = lib.mkForce {
		"/boot" = {
			device = "/dev/disk/by-label/FIRMWARE";
			fsType = "vfat";
			# we NEED this mounted
		};
		"/" = {
			device = "/dev/disk/by-label/NIXOS_SD";
			fsType = "ext4";
		};
	};
}
```

I'll make a PR soon.

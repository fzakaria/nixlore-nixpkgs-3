From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sat, 16 Nov 2019 01:51:30 +0000
Message-ID: <63720.c554592033@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-554592033
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Question: How do I add commands to run after image creation?
>
> maybe you you could create a nixos sd-image based on the existing one [1] which enables openssh service by default... (assuming you plug the pi to some passwordless network, ethernet or something for it to be useful ;)
>
> [1] https://nixos.wiki/wiki/NixOS_on_ARM#Build_your_own_image

`nixpkgs/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix` imports `../../profiles/installation-device.nix` which actually disables SSH by default:
```nix
{
    systemd.services.sshd.wantedBy = mkOverride 50 [];
}
```
Edit1: My current imports:, will update later
```nix
{
	imports = [
		<nixpkgs/nixos/modules/installer/cd-dvd/sd-image.nix>
		<nixpkgs/nixos/modules/profiles/clone-config.nix>
		<nixpkgs/nixos/modules/profiles/headless.nix>
		<nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
		<nixpkgs/nixos/modules/installer/scan/detected.nix>
	 	<nixpkgs/nixos/modules/installer/scan/not-detected.nix>
	];
}
```

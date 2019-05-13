From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi frequently gives errors on `nixos-rebuild switch`
Date: Mon, 13 May 2019 21:24:34 +0000
Message-ID: <61424.c491992594@nixpkgs.nixlore.dev>
In-Reply-To: <61424@nixpkgs.nixlore.dev>
References: <61424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61424#issuecomment-491992594
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These systemd mountpoints might not support a reload.
A rebooted system shows all *.mount* services as active.
`systemctl restart var-lib-unifi-$mpath.mount` seems to work.

@lilyball, you can check the output of `mount | grep unifi` and for each *var-lib-unifi-$mpath.mount* run the appropriate command (i.e. $mpath=lib):
`systemctl status var-lib-unifi-lib.mount`

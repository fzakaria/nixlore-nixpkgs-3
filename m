From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Mon, 27 Feb 2017 18:48:45 +0000
Message-ID: <22948.c282812232@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-282812232
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti it most likely fail because it fails to mount something (`Dependency failed for Local File Systems`). Can you login into emergency mode and check out which .mount unit fails? Just enter `systemctl` and then skip over the list for failing `.mount` units.

**Update**: After reading your logs, I saw that that it tries to mount this disk `dev-disk-by\x2dlabel-boot.device`. This should not be in the list of filesystems of a container. Can you spot it in your configuration?
Otherwise as a workaround adding `nofail` should prevent systemd from refusing to start:

```
  fileSystems = [
    { mountPoint = "/boot";
      device = "/dev/disk/by-label/boot";
      options = ["nofail"];
    }
];

```

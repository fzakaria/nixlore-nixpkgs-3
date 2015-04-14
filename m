From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Tue, 14 Apr 2015 00:51:24 +0000
Message-ID: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[See #6662 for more discussion of how I got here and why I'm doing it this way]

This is my initial attempt at getting a working configure-from-user-data NixOS image working. The basic idea is to create an "unstable" NixOS image: its `/etc/nixos/configuration.nix` doesn't actually specify the way the machine is configured, but rather assumes that an `/etc/nixos/amazon-init.nix` exists, which is not bundled inside the image. Instead of bundling `amazon-init.nix`, the image bundles a `postBootCommands` script that downloads the EC2 user-data and writes it into `/etc/nixos/amazon-init.nix`.

The "unstable" NixOS image thus only configures itself from user-data on first boot, since when it calls `nixos-rebuild switch` on your personalized configuration, the custom `postBootCommands` will go away.

User-data should look something like:

``` nix
### http://nixos.org/channels/nixos-unstable nixos

{
  # Insert your config here, and you'll probably not want me to log into your box so
  # change the user below, or don't put one there at all!

  security.sudo.wheelNeedsPassword = false;

  users.extraUsers.copumpkin = 
    { createHome      = true;
      home            = "/home/copumpkin";
      description     = "Dan P";
      extraGroups     = [ "wheel" ];
      useDefaultShell = true;
      openssh.authorizedKeys.keys = [
        "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCkoril5uKjJohHvqz9Ys9R2rBH95MUb4Rxo5kcuRvEIwMranQ7xP5eU7rZqfv7elE1DLfMs19via+btUX3w8o4juYxzXjafnH6Mck5hYdvxNnErW6gsp0vGDQ0ruRCQx3UmOuC5Ld/wXY7iMQqOlxeLZF2dVCKP1+BSs37wLC7scXYu0U+wODprVpAsZIOwLP85w/uCNlC8wbvNDWG+Hx+XD/ml2ezQiNBRnh7Qo3QKgpUvVBO0d9z84g92D2H9IA+pEpJiWFcYKGEowKSVQVFCi5LoWRiz8XLKL+JeBt5mmmqjmJua6o8lXV7+nba//KCIkG+IWS4nwKQlpzZXc4H"
      ];
    };
}
```

One thing to note is the `###` section at the top, which specifies the channels (I just strip off the `###` and direct into `~/.nix-channels`)

If you trust me and want to try it out, I'm hosting a public AMI (until I get sick of paying for storage) of the above with ID `ami-1c477874`.

Questions for anyone still reading:
- Is this the best way to do it? The `postBootCommands` with periodic timed check feels kind of hacky, but I also can't use a systemd service and activation scripts didn't work either.
- Is this the best format for user-data? I like it because it's simple, specifies the full machine (with channels, although I'm not necessarily sold on the `###` convention), and is very clearly just nixos configuration. Unfortunately it's not compatible with the existing format nixops uses for its temporary host keys, but I'd rather make it use a clean nix configuration file than force this into that format and have to deal with escaping and other ugliness. I haven't used NixOps much so perhaps it'll be too painful to transition it, but if possible I'd like the user-data format to be clean.

Note that it's still a WIP, so I'll obviously take out the useless `echo` calls and such before merging :smile: 

cc @edolstra @shlevy @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7370
base-commit: f0753327f00940c9274320f41b76766bbf2b21a3

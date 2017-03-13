From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unclutter-xfixes does not work on boot
Date: Mon, 13 Mar 2017 17:28:34 +0000
Message-ID: <23491.c286181336@nixpkgs.nixlore.dev>
In-Reply-To: <23491@nixpkgs.nixlore.dev>
References: <23491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23491#issuecomment-286181336
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.$service.enable = true;` for a user service will only make it available.
If you want the service to run when the session for a specific `$user` is loaded you have to symlink the unit file to `$XDG_CONFIG_HOME/systemd/user/default.target.wants/$service.service`, which defaults to `/home/$user/.config/systemd/user/default.target.wants/$service.service`.

You can use `systemctl --user enable $service` however the unit file has no `[install]` session so systemd will create a symlink in `$XDG_CONFIG_HOME/systemd/user/$service.service`. You then have to move it to the correct target directory. Anyway creating a simple empty file with the name of the unit will suffice.

I specifically tested everything in a virtual machine (at 2839b10) with the following configuration
```nix
{ config, pkgs, ...}:
{
  users.extraUsers.vm = {
    isNormalUser = true;
    password     = "vm";
  };

  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
  };

  services.unclutter-xfixes.enable = true;
}
```
running these commands
```
$ mkdir -p ~/.config/systemd/user/default.target.wants
$ touch ~/.config/systemd/user/default.target.wants/unclutter-xfixes.service
```

logging out and logging in again and checking the whether the service has been started and was running correctly.

Adding `default.target` to the `wantedBy` will cause the service to start without needing further intervention but it will act on *every* user, including the ones without a display causing even more trouble (https://github.com/NixOS/nixpkgs/issues/17858).

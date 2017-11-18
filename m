From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: downgrades kodiPlugin.joystick to compatible version 1.3.2
Date: Sat, 18 Nov 2017 06:11:53 +0000
Message-ID: <30790.c345421512@nixpkgs.nixlore.dev>
In-Reply-To: <30790@nixpkgs.nixlore.dev>
References: <30790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30790#issuecomment-345421512
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this commit also makes a Sony DualShock 4 v2 controller work with Kodi.

BTW, you don't need to symlink the plugin manually into your home directory.
If you want to enable the joystick plugin in Kodi you can simply add the following to your `/etc/nixos/configuration.nix `:
```
  nixpkgs.config = {
    kodi = {
      enableJoystick = true;
    };
  };
```
After doing `nixos-rebuild switch` to activate your new configuration (and after removing the symlink you created manually) it should just work. However, if you have installed Kodi with `nix-env -i`, then probably you'd need to upgrade Kodi with `nix-env -u` (I'm not entirely sure because I don't use `nix-env`).

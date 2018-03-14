From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Wed, 14 Mar 2018 18:58:40 +0000
Message-ID: <27050.c373137602@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-373137602
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My recent attempts still brought nothing:

nixpkgs.config.pulseaudio = true;

environment.systemPackages = with pkgs; [
....
pavucontrol
pamixer
phonon-backend-vlc
phonon-backend-gstreamer
... ];

hardware.pulseaudio.enable = true;
hardware.pulseaudio.package = pkgs.pulseaudioFull;
hardware.pulseaudio.support32Bit = true;
sound.enable = true;

The user is in audio group.

-- -- --
this is result of search for "phonon" in /nix/store:
https://gist.github.com/cx405/0d0db59724ed3009869b57667e375dc0
-- -- --
result of searching "phonon" + "backend":
https://gist.github.com/cx405/313aefc02579007b94ce50a1d949c03e
-- -- --
the user ottidmes from #nixos irc has suggested to add/replace with these pkgs:
libsForQt5.phonon-backend-gstreamer
libsForQt5.phonon-backend-vlc

after nixos-rebuild switch, reboot and nix-collect-garbage, nothing changed. backends are still missing.

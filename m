From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Sun, 27 Sep 2020 10:45:18 +0000
Message-ID: <71362.c699618423@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-699618423
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have a working configurations !

### SpotifyD with PulseAudio in system wide mode

```nix
{ config, pkgs, ... }:

{
  hardware.pulseaudio = {
    enable = true;
    package = pkgs.pulseaudioFull;

    # there is no real user on the Raspberry Pi
    # running daemon system wide should be safe this allow some services (such as: SpotifyD)
    systemWide = true;
  };

  services.spotifyd = {
    # don't use SpotifyD service from nixpkgs
    # * PulseAudio seems to not work with DynamicUser
    # * cache's directory is forced
    enable = false;
  };

  # put configuration file on the default location for SpotifyD as per the documentation https://github.com/Spotifyd/spotifyd/blob/cfef0ad92f/README.md#L172
  environment.etc."xdg/spotifyd/spotifyd.conf".text = ''
    [global]
    username = pinage404
    password = ${builtins.readFile ./spotifyd.pass}

    backend = pulseaudio

    cache_path = ${config.users.users.spotifyd.home}/.cache/spotifyd/
  '';

  users = {
    users.spotifyd = {
      isSystemUser = true;
      home = "/home/spotifyd";
      createHome = true;
      description = "spotifyd";
      group = "spotifyd";
      shell = pkgs.bash;
      extraGroups = [ "audio" ];
    };
    groups.spotifyd = {};
  };

  systemd.services.spotifyd = {
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" "sound.target" ];
    description = "spotifyd, a Spotify playing daemon";
    serviceConfig = {
      ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon";
      Restart = "always";
      RestartSec = 12;
      DynamicUser = false;
      User = "spotifyd";
      SupplementaryGroups = [ "audio" ];
    };
  };
}
```

Full and real configuration can be found here :

* [general configuration](https://gitlab.com/pinage404/nixos_config/-/blob/eaf01d9782ef1b0462427d8940bb63d1c9ea911f/machine/raspberry_pi_3_b/configuration.nix)
* [Alsa + PulseAudio](https://gitlab.com/pinage404/nixos_config/-/blob/eaf01d9782ef1b0462427d8940bb63d1c9ea911f/hardware/audio.nix)
* [Alsa](https://gitlab.com/pinage404/nixos_config/-/blob/eaf01d9782ef1b0462427d8940bb63d1c9ea911f/machine/raspberry_pi_3_b/audio_sound_alsa_config.nix)
* [PulseAudio](https://gitlab.com/pinage404/nixos_config/-/blob/eaf01d9782ef1b0462427d8940bb63d1c9ea911f/machine/raspberry_pi_3_b/audio_sound_pulseaudio_config.nix)
* [SpotifyD](https://gitlab.com/pinage404/nixos_config/-/blob/eaf01d9782ef1b0462427d8940bb63d1c9ea911f/service/spotifyd.nix)

### SpotifyD with ALSA

```nix
{
	sound.enable = true;

	services.spotifyd = {
		enable = true;
		config = ''
			[global]
			username = pinage404
			password = ${builtins.readFile ./spotifyd.pass}

			backend = alsa

			#cache_path = NixOS' service force it to /var/cache/spotifyd/
		'';
	};
}
```

Full and real configuration can be found here :

* [General configuration with Alsa](https://gitlab.com/pinage404/nixos_config/-/blob/9a91afdd4e47e569fe23af77f061a3e1dbe4eb2a/machine/raspberry_pi_3_b/configuration.nix)
* [Alsa](https://gitlab.com/pinage404/nixos_config/-/blob/9a91afdd4e47e569fe23af77f061a3e1dbe4eb2a/machine/raspberry_pi_3_b/audio_sound_alsa_config.nix)
* [SpotifyD](https://gitlab.com/pinage404/nixos_config/-/blob/9a91afdd4e47e569fe23af77f061a3e1dbe4eb2a/service/spotifyd.nix)

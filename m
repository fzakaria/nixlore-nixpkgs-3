From: "foopub" <foopub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Mon, 26 May 2025 20:36:17 +0000
Message-ID: <71362.c2910594334@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-2910594334
X-GitHub-Login: foopub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use pipewire. Since sudo -u spotifyd speaker-test gave the same error, the problem is clearly with pipewire user control, not spotifyd itself.

Solution here WORKS for me:
https://discourse.nixos.org/t/pipewire-host-not-found-and-is-inactive/41533

```
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    systemWide = true;
  };
  services.spotifyd = {
    enable = true;
    settings.global = {
      device_name = "Spotifyd_NixOS";
      device_type = "home_thing";
      backend = "alsa";
      volume_controller = "none";
      initial_volume = 100;
      audio_format = "S32";
      bitrate = 320;
      no_audio_cache = false;
      volume_normalisation = false;
      autoplay = false;
      disable_discovery = true;
      use_mpris = false;
    };
  };
  systemd.services.spotifyd.serviceConfig.SupplementaryGroups = [ "pipewire" ];
```
I ran spotifyd as user to create the credentials.json and simply copied the file from my user cache to the one that's hardcoded in the package. On that note the cache dir in the spotifyd config gets overridden by the command line --cache-path arg https://github.com/NixOS/nixpkgs/blob/7c43f080a7f28b2774f3b3f43234ca11661bf334/nixos/modules/services/audio/spotifyd.nix#L67

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Sat, 02 Jan 2021 11:18:37 +0000
Message-ID: <71362.c753461502@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-753461502
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still up to date?

In my case, the only config necessary was to enable anonymous auth on `module-native-protocol-unix`:

```
  hardware.pulseaudio.enable = true;
  hardware.pulseaudio.systemWide = true;

  # required for spotifyd to be able to connect
  hardware.pulseaudio.extraConfig = ''
    unload-module module-native-protocol-unix
    load-module module-native-protocol-unix auth-anonymous=1
  '';
  services.spotifyd = {
    enable = true;
    config = ''
      [global]
      zeroconf_port = 5354
      backend = pulseaudio
      bitrate = 320
    '';
  };

```

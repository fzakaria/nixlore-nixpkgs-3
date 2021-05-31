From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Mon, 31 May 2021 17:43:30 +0000
Message-ID: <71362.c851613779@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-851613779
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my approach. I wanted to run it as a user unit
```
{ pkgs, ... }:
let
  spotifyd = pkgs.spotifyd.override { withMpris = true; withPulseAudio = true; };
  spotifydConf = pkgs.writeText "spotifyd-config" ''
    [global]
    username = "??????"
    password = "??????"
    backend = "pulseaudio"
    bitrate = 320
    use_mpris = true
  '';
in
{
  systemd.user.services.spotifyd = {
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" "sound.target" ];
    description = "spotifyd, a Spotify playing daemon";
    serviceConfig = {
      ExecStart = "${spotifyd}/bin/spotifyd --no-daemon --cache-path=\${HOME}/.cache/spotifyd --config-path=${spotifydConf}";
      Restart = "always";
      RestartSec = 12;
    };
  };

  environment.systemPackages = with pkgs; [
    spotify-tui
  ];
}

```
and
```
{ pkgs, ... }:
{
  sound.enable = true;
  hardware.pulseaudio = {
    enable = true;
    package = pkgs.pulseaudioFull;
  };
}

```

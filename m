From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is unable to connect to pulseaudio
Date: Thu, 18 Feb 2021 07:36:42 +0000
Message-ID: <39635.c781122911@nixpkgs.nixlore.dev>
In-Reply-To: <39635@nixpkgs.nixlore.dev>
References: <39635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39635#issuecomment-781122911
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know I'm a few years late, but modifying your global pulseaudio configuration does not cause your *local* pulseaudio daemon to be restarted. You need to manually restart it for the changes to come to effect.

```
systemctl --user restart pulseaudio.service
```

I now have the following configuration and (user) pulseaudio restarted. So far everything works.

``` nix
  services.mopidy = {
    enable = true;
    extensionPackages = with pkgs; [ mopidy-spotify mopidy-mpd ];
    configuration = ''
      [audio]
      output = pulsesink server=127.0.0.1
    '';
    extraConfigFiles = ["/path/to/spotify.conf"];
  };
  hardware = {
    pulseaudio = {
      extraModules = [ pkgs.pulseaudio-modules-bt ];
      tcp = {
        enable = true;
        anonymousClients.allowedIpRanges = ["127.0.0.1"];
      };

    };
  };
```

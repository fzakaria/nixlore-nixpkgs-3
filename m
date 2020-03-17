From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy: Create a mopidyPackages set
Date: Tue, 17 Mar 2020 15:37:24 +0000
Message-ID: <82651.c600139044@nixpkgs.nixlore.dev>
In-Reply-To: <82651@nixpkgs.nixlore.dev>
References: <82651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82651#issuecomment-600139044
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis I tested Mopidy quickly with a minimal setup and it seems to work, thanks!

Just for reference, here's my config:

```
    config.services.mopidy = let
      dataDir = config.services.mopidy.dataDir;
    in {
      enable = true;
      configuration = ''
      [mpd]
      hostname = 0.0.0.0
      [audio]
      output = pulsesink server=127.0.0.1
      '';
      extensionPackages = [
        pkgs.mopidy-iris
      ];
    };

    # Allow Mopidy to play sound via Pulseaudio that might be running under some
    # other user.
    hardware.pulseaudio.extraConfig = ''
      load-module module-native-protocol-tcp auth-ip-acl=127.0.0.1
    '';

    # The default doesn't set permissions correctly
    systemd.services.mopidy.preStart = "mkdir -p ${dataDir} && chown -R mopidy:mopidy  ${dataDir} && chmod -R o-rwx ${dataDir}";
```

I could then try to look into the extensions once this PR is merged.

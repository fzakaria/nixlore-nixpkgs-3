From: "jgedarovich" <jgedarovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio equalizer "qpaeq" has missing run-time dependencies
Date: Fri, 07 Sep 2018 17:20:04 +0000
Message-ID: <8384.c419508228@nixpkgs.nixlore.dev>
In-Reply-To: <8384@nixpkgs.nixlore.dev>
References: <8384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8384#issuecomment-419508228
X-GitHub-Login: jgedarovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru 's workaround didn't work for me but the following did:

added:
```
  hardware.pulseaudio.extraConfig = ''
load-module module-equalizer-sink
load-module module-dbus-protocol
'';
```
to configuration.nix, and did a 
```
nixos-rebuild --switch
```

then I found I still needed to restart pulseaudio with 

```
systemctl --user restart pulseaudio
```

then I was able to run a slightly modified version of the nix-shell command to get qpaeq to run:

```
nix-shell -p python27Full python27Packages.pyqt4 python27Packages.dbus-python --command qpaeq
```

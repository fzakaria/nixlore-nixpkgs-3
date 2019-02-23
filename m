From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] NixOS Xorg service: should we remove `intel` from default `videoDrivers`
Date: Sat, 23 Feb 2019 15:32:49 +0000
Message-ID: <55520.c466662354@nixpkgs.nixlore.dev>
In-Reply-To: <55520@nixpkgs.nixlore.dev>
References: <55520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-466662354
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So #55583 caught me by surprise as output names in xrandr changed from `{ DP1, DP2, HDMI2 }` ⇒ `{ DP-1, DP-2, HDMI-2 }` which broke my X session script:

```nix
  services.xserver.displayManager. sessionCommands = ''
    ${pkgs.xorg.xrandr}/bin/xrandr --output DP1 --right-of HDMI2 --primary
    ${pkgs.xorg.xrandr}/bin/xrandr --output DP2 --right-of DP1
  '';
```

As well as my i3 bar & workspace setup:

```
# Start i3bar to display a workspace bar (plus the system information i3status
# finds out, if available)
bar {
        status_command i3status --config ~/.i3/status.conf
        position top
        output LVDS1
        output DP1
        output eDP1
}

workspace 1 output HDMI2
workspace 2 output DP1
workspace 3 output DP2
```

Might be worth mentionning this specifically in `nixos/doc/manual/release-notes/rl-1903.xml` ?

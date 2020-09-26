From: "toothbrush" <toothbrush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add libinput xorg configuration for mouse pointers (in addition to touchpad).
Date: Sat, 26 Sep 2020 12:54:07 +0000
Message-ID: <63633.c699491939@nixpkgs.nixlore.dev>
In-Reply-To: <63633@nixpkgs.nixlore.dev>
References: <63633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63633#issuecomment-699491939
X-GitHub-Login: toothbrush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the right place to post, but i'd love something like this too.  I've been struggling to get my Thinkpad touchpad and "red dot" trackpoint to be tolerable (i'm a convert from MacBook, which for all its faults has a great touchpad and scrolling experience).  What i currently use, is:

```
  services.xserver.displayManager.sessionCommands = ''
    ${pkgs.xorg.xinput} --set-prop 'SynPS/2 Synaptics TouchPad' 'libinput Accel Speed' 0.6
    ${pkgs.xorg.xinput} --set-prop 'TPPS/2 Elan TrackPoint' 'libinput Accel Speed' -0.5
  '';
```

but the disadvantage of this is that it seems to sometimes "forget" my config and revert to default speeds.  Is `services.xserver.libinput.accelSpeed` the recommended mechanism to set, declaratively, a different speed for trackpoints and touchpads on a Thinkpad?

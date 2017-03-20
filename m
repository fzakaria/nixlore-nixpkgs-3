From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should be able to use libinput as alternative to evdev
Date: Mon, 20 Mar 2017 05:29:37 +0000
Message-ID: <17841.c287681176@nixpkgs.nixlore.dev>
In-Reply-To: <17841@nixpkgs.nixlore.dev>
References: <17841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17841#issuecomment-287681176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at #19022 I found a fix for my problem from @DamienCassou 
``` nix
{
  services.xserver = {
    libinput.enable = true;
    synaptics.enable = false;

    config = ''
      Section "InputClass"
        Identifier     "Enable libinput for TrackPoint"
        MatchIsPointer "on"
        Driver         "libinput"
      EndSection
    '';
  };
}
```

I took out
```nix
        Option         "ScrollMethod" "button"
        Option         "ScrollButton" "8"
```
Because libinput takes care of that by itself very well.

*Edit* : It would still be nice to be able to use libinput globally

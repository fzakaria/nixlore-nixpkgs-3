From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trackpoint stops working sporadically on Lenovo X1 Carbon
Date: Wed, 28 Sep 2016 07:47:16 +0000
Message-ID: <19022.c250095970@nixpkgs.nixlore.dev>
In-Reply-To: <19022@nixpkgs.nixlore.dev>
References: <19022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19022#issuecomment-250095970
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to stop using `hardware.trackpoint` and replace that by `libinput`. Try:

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
        Option         "ScrollMethod" "button"
        Option         "ScrollButton" "8"
      EndSection
    '';
  };
}
```

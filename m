From: "nomelif" <nomelif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee fails to keep GPU awake
Date: Sat, 04 Jan 2020 23:42:59 +0000
Message-ID: <76932.c570829783@nixpkgs.nixlore.dev>
In-Reply-To: <76932@nixpkgs.nixlore.dev>
References: <76932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76932#issuecomment-570829783
X-GitHub-Login: nomelif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to make an overlay file that looks like this:

```self: super:
{
   bumblebee = super.bumblebee.overrideAttrs (oldAttrs: rec {
     postFixup = ''
     
     echo '
Section "ServerLayout"
    Identifier  "Layout0"
    Option      "AutoAddDevices" "false"
    Option      "AutoAddGPU" "false"
EndSection

Section "Device"
    Identifier  "DiscreteNvidia"
    Driver      "nvidia"
    VendorName  "NVIDIA Corporation"

    Option "ProbeAllGpus" "false"

    Option "NoLogo" "true"

# Disable display device
Option "UseEDID" "false"
Option "UseDisplayDevice" "none"
Option "HardDPMS" "false"

EndSection' > $out/etc/bumblebee/xorg.conf.nvidia

     echo '''
     cat $out/etc/bumblebee/xorg.conf.nvidia
     echo '''

     '';
   });
}
```

It is by no means pretty but it does get the job done on my machine. I would be glad to try to make this more presentable, but it is 1:42 my time so I am gonna pass out. Thanks for the help.

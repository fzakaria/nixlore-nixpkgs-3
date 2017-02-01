From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: Service redshift with wrong brightness
Date: Wed, 01 Feb 2017 08:39:59 +0000
Message-ID: <22335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22335
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

16.09.git.89c567c (Flounder)

I am using Plasma5, but after I logged out, RedShift displayed a login screen on my main monitor in a way too dim fashion. Additionally, I was not able to move the mouse to this login screen. After a reboot everything was fine again. 

Relevant configuration:
```
  services.redshift.enable = true;
  services.redshift.brightness.day = "0.8";
  services.redshift.brightness.night = "0.4";
  services.redshift.latitude = "52";
  services.redshift.longitude = "4";

  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.kde5.enable = true;
```
```
Graphics hardware: NVIDIA Corporation GM107M [GeForce GTX 960M] (rev a2)
```

The whole point of a service like redshift is that it should *always* work. I am not sure whether there are any debugging files for redshift, but I would like to see a feature where one can configure such a file, if it doesn't exist yet. 

It might be that this cannot be debugged in its current state, but I am sure this will also happen to others, and as such at least there is just a starting point for further investigation and collecting experiences.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22335

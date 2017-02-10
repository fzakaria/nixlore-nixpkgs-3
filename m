From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed unmounting /home when RedShift is enabled
Date: Fri, 10 Feb 2017 17:02:37 +0000
Message-ID: <22633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22633
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have been observing the following issue on three different machines (a desktop, an old laptop and a recent laptop). Their configurations can be found here https://github.com/Zimmi48/dotfiles but I don't think this is really relevant for this.

After enabling the RedShift service in the following way:
```
  # RedShift changes the color of the screen to a redder tone when night is approaching
  services.redshift = {
    enable = true;
    latitude = "48.8";
    longitude = "2.3";
    extraOptions = [ "-m randr" ];
  };
```

I suddenly get the following failures at shutdown:
```
[Failed] unmounting /run/user/1000
[Failed] unmounting /home
```

I am reporting this issue even though I am not affected by it. I would like to ask though if I can safely ignore it or if I should remove the RedShift service until this issue is solved.

### Steps to reproduce

Add the lines to the configuration, reboot, do something for a while like browsing the internet or stuff in the terminal, shutdown.

## Technical details

* System: 16.09.1650.d2cd8a0 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.1650.d2cd8a0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22633

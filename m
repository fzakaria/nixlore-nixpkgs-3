From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modeline configuration?
Date: Thu, 07 Jul 2016 22:31:11 +0000
Message-ID: <16789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16789
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After running into a strange incident with my GPU misreporting the resolution of my monitor over VGA, I've had to [manually configure a modeline](https://wiki.archlinux.org/index.php/xrandr#Adding_undetected_resolutions) to get to the correct (1680x1050) maximum resolution, rather than 1024x768. The relevant section in my `configuration.nix` now looks like this:

``` nix
  services.xserver = {
    videoDrivers = ["intel"];
    resolutions = [{ x = 1680; y = 1050; } { x = 1024; y = 768; }];
    monitorSection = ''
      Modeline "1680x1050" 146.25  1680 1784 1960 2240  1050 1053 1059 1089 -hsync +vsync
      Option "PreferredMode" "1680x1050"
    '';
  };
```

Would it perhaps be an idea to have a separate configuration option in the `xserver` service for custom Modelines, potentially even using `cwt` to determine the parameters from the resolution? This would make the process of dealing with misdetections quite a bit less error-prone and more obvious.
## Technical details
- System: NixOS 16.03.1028.0546a4a (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.1028.0546a4a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16789

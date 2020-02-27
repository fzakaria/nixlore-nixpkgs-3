From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HomeAssistant fails to start if using dependencies
Date: Thu, 27 Feb 2020 23:47:48 +0000
Message-ID: <81222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81222
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to install home assistant but when I tried adding one of the sensors "mitemp_bt" it wouldn't boot
saying that the module mitemp_bt was not found. I tried upgrading to nixos-unstable but now it's refusing to boot because it can't setup the met.weather platform due to missing the metno module.

I tried turning off autoExtraComponents and adding extraComponents manually in the package override but that didn't work either.

```
  services.home-assistant = {
    package = pkgs.home-assistant.override {
      extraPackages = ps: with ps; [ colorlog ];
    };
    enable = true;
    openFirewall = true;
    port = 8123;
    config = {
      homeassistant = {
        name = "foo";
        time_zone = "Europe/Paris";
        latitude = ..;
        longitude = ....;
        elevation = 1;
        unit_system = "metric";
      };
      sensor = [
        { platform = "mitemp_bt";
          mac  = "......";
          monitored_conditions = [ "temperature" "humidity" "battery" ];
        }
      ];
      # I really don't know why this is needed but the interface doesn't work otherwise
      config = {};
      http = {
        server_host = "0.0.0.0";
        server_port = 8123;
      };
      lovelace = { mode = "yaml"; };
      logger = { default = "debug"; };
    };
  };
```

What am I doing wrong?

ping @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81222

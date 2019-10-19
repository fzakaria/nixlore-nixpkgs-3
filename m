From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Home assistant hangs on second onboarding screen indefinitely
Date: Sat, 19 Oct 2019 09:54:26 +0000
Message-ID: <71382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71382
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm using the `home-assistant` service module to install home-assistant on my intel NUC running NixOS 19.09. 
The installation works fine and I can visit `IP:8123` where I'm presented with the `first` onboarding screen which is creating my account. I fill in the form and click next. On the next screen there's just a spinner that keeps loading forever. The chrome debug console does not appear to report anything useful (ie. I don't see any non 2xx responses).

**To Reproduce**
This is my config:

```
# Home Assistant
  services.home-assistant = {
    package = pkgs.home-assistant.override {
      extraPackages = ps: with ps; [ colorlog ];
    };
    enable = true;
    openFirewall = true;
    configWritable = true;
    port = 8123;
    config = {
      homeassistant = {
        name = "Name";
        time_zone = "Europe/Amsterdam";
        latitude = ....;
        longitude = ...;
        elevation = 1;
        unit_system = "metric";
      };
      # Enable the frontend
      frontend = {};
      lovelace = { mode = "yaml"; };
    };
  };
```

I tried disabling the firewall altogether, thinking that might be the problem, but it didn't help. 

**Expected behavior**

I've tested the hass docker image locally with the same config and with that, on the second screen I get a map to choose my location and an option to pick metric vs imperial. And after clicking next I'm presented with the main dashboard. There's a question of why it's prompting me for this info if I already defined it in the config file but this might be a separate issue. 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.840.8bf142e001b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


ping @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71382

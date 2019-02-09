From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant setup
Date: Sat, 09 Feb 2019 17:57:38 +0000
Message-ID: <55479.c462065306@nixpkgs.nixlore.dev>
In-Reply-To: <55479@nixpkgs.nixlore.dev>
References: <55479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55479#issuecomment-462065306
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying a few things to investigate the problems. Here is a full recap of what is wrong and what I did to try to fix it.

### Current config
```
  services.home-assistant = {
    enable = true;
    package = pkgs.home-assistant.override {
      extraPackages = ps: with ps; [ colorlog ];
    };
    port = 8123;
    config = {
      homeassistant = {
        name = "Home";
        time_zone = "Europe/Paris";
        latitude = 1;
        longitude = 1;
        elevation = 1;
        unit_system = "metric";
        temperature_unit = "C";
      };
      # Enable the frontend
      frontend = {};
      http = {};
    };
  };
```
### Problems

- I'm trying to use the `check_config` script to test the generated config. I'm using `/nix/store/<hash>-python3-3.7.2/bin/python3.7 /nix/store/<hash>-homeassistant-0.86.4/bin/hass --script check_config -c /var/lib/hass/` but this results in
```
  File "/nix/store/<hash>-homeassistant-0.86.4/bin/hass", line 2
    export PATH='/nix/store/<hash>-python3-3.7.2/bin:/nix/store/<hash>-homeassistant-0.86.4/bin:/nix/store/<hash>-python3.7-setuptools-40.6.2/bin:/nix/store/<hash>-python3.7-chardet-3.0.4/bin:/nix/store/<hash>-python3.7-PyJWT-1.6.4/bin:/nix/store/<hash>-python3.7-pip-18.1/bin:/nix/store/<hash>-python3.7-python-slugify-1.2.6/bin:/nix/store/<hash>-python3.7-Unidecode-1.0.23/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax

```
Sidenote: The invalid syntax come from `/bin'${PATH:+':'}$PATH` at the end, Github just doesn't show the arrow at the right position.

Simply running `./hass --script check_config -c /var/lib/hass/` from the store path lead to `ERROR:homeassistant.util.package:Unable to install package colorlog==4.0.2: /nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2/bin/python3.7: No module named pip`

Am i missing something here?

- Second problem, frontend is not working. From an external machine, I get a timeout and from localhost just nothing (`curl localhost:8123` returns a blank line).

### What I tried

- Changing the port used by home-automation
- Triple-checked firewall (every other service works perfectly fine on this server)
- Disabled everything but home-assistant
- Checked server has access to internet with correct DNS
- Tried to look more closely in the log (but can't due to bug number 1)
- Walk-through the documentation in case I was missing something

I'm out of idea, if the problem persists I will probably go with a docker installation instead. Any help/advice is welcome and appreciated!

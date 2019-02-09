From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Home-assistant setup
Date: Sat, 09 Feb 2019 14:12:42 +0000
Message-ID: <55479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55479
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hi,

I'm trying to setup an home-assistant server using NixOS (cc @dotlambda @peterhoeg ). I'm using the package `home-assistant` from the channel `unstable` (also tested on the release channel).

My configuration is the following:

```
{ config, pkgs, ... }:
{
  services.home-assistant = {
    enable = true;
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
      frontend = { };
    };
  };
}
```

The resulting config, `/var/lib/hass/configuration.yaml` is the following:
```
frontend: {}
homeassistant:
  elevation: 1
  latitude: 1
  longitude: 1
  name: Home
  temperature_unit: C
  time_zone: Europe/Paris
  unit_system: metric
http:
  server_port: '8123'
```

I have no experience with home-assistant but I believe that:
- The `frontend` field should be empty, not `{}`
- The `server_port` should be an integer not between quote

Finally, I have no access to the frontend, `ip:8123` results in a timeout.

`systemctl status home-assistant.service` gives me:
```
home-assistant.service - Home Assistant
   Loaded: loaded (/nix/store/y95lbh8k79wa7kji6f4s3cj8a4w57w5j-unit-home-assistant.service/home-assistant.service; linked; vendor preset: enabled)
   Active: active (running) since Sat 2019-02-09 14:59:03 CET; 9min ago
  Process: 3297 ExecStartPre=/nix/store/5xvk246sl8gp6bjpl303iw2jlyq1nhaf-unit-script-home-assistant-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 3308 (.hass-wrapped)
    Tasks: 12 (limit: 4915)
   Memory: 37.9M
   CGroup: /system.slice/home-assistant.service
           └─3308 /nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2/bin/python3.7 /nix/store/m05yyxd8n6k0fywjvh7bf1r91flxsyfh-homeassistant-0.86.4/bin/>

Feb 09 14:59:06 hostname hass[3308]: 2019-02-09 14:59:06 INFO (MainThread) [homeassistant.setup] Setting up auth
Feb 09 14:59:06 hostname hass[3308]: 2019-02-09 14:59:06 INFO (MainThread) [homeassistant.setup] Setup of domain auth took 0.0 seconds.
Feb 09 14:59:06 hostname hass[3308]: 2019-02-09 14:59:06 INFO (MainThread) [homeassistant.setup] Setting up onboarding
Feb 09 14:59:06 hostname hass[3308]: 2019-02-09 14:59:06 INFO (MainThread) [homeassistant.setup] Setup of domain api took 0.0 seconds.
Feb 09 14:59:06 hostname hass[3308]: 2019-02-09 14:59:06 INFO (MainThread) [homeassistant.setup] Setup of domain onboarding took 0.0 seconds.
Feb 09 14:59:06 hostname hass[3308]: 2019-02-09 14:59:06 INFO (MainThread) [homeassistant.setup] Setting up frontend
Feb 09 14:59:07 hostname hass[3308]: 2019-02-09 14:59:07 INFO (MainThread) [homeassistant.setup] Setup of domain frontend took 1.0 seconds.
Feb 09 14:59:07 hostname hass[3308]: 2019-02-09 14:59:07 INFO (MainThread) [homeassistant.bootstrap] Home Assistant initialized in 1.65s
Feb 09 14:59:07 hostname hass[3308]: 2019-02-09 14:59:07 INFO (MainThread) [homeassistant.core] Starting Home Assistant
Feb 09 14:59:07 hostname hass[3308]: 2019-02-09 14:59:07 INFO (MainThread) [homeassistant.core] Timer:starting
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 18.09.git.3acebb03952 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
```


Thank you for any information or lead you could provide to make this work as intended. I'd be happy to help fix the issue if the problem is confirmed and not from a mistake of mine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55479

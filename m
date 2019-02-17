From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Sun, 17 Feb 2019 18:15:51 +0000
Message-ID: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Nixos build error when using a MQTT sensor, following [this configuration](https://www.home-assistant.io/components/sensor.mqtt/).

```
error: attribute 'sensor.mqtt' missing, at /nix/store/qxw43qslgcx5g61npzficqqvyciwxrml-unstable-19.03pre169108.36f31600749/unstable/pkgs/servers/home-assistant/default.nix:82:28
```

### Steps to reproduce

```nix
services.home-assistant = {
  enable = true;
  package = unstable.home-assistant;
  config = {
    sensor = [ 
      {
        name = "Temperature room";
        platform = "mqtt";
        state_topic = "sensors/temperature/room";
        qos = 0;
        unit_of_measurement = "°C";
      }
    ];
  };
};

```
`unstable` being the `nixos-unstable` channel.

## Technical details

The corresponding line seems to have been removed in : `6cb6b90f1a67f0513fa34c3db880684e6ae533a6` which is the commit for the update to `0.86.4`.

Maybe the code has changed and the python script no longer recognises sensors correctly ?

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.95, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2203.9bd45dddf81, unstable-19.03pre169108.36f31600749"`
 - nixpkgs: `/var/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55958

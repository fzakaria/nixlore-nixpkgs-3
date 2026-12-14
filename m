From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: support multiple instances
Date: Mon, 14 Dec 2026 18:56:15 +0000
Message-ID: <602356.c7710363014@nixpkgs.nixlore.dev>
In-Reply-To: <602356@nixpkgs.nixlore.dev>
References: <602356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602356#issuecomment-7710363014
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214185615.CS0spg_DKWOXAMXdyJx-jKAEaHE9UFvgtEwMbd4fQW4@z>

tested on real hardware, two zigbee coordinators with two zigbee2mqtt instances
```nix
    zigbee2mqtt-module.url = "github:matdibu/nixpkgs/zigbee2mqtt-multi-instance";
```
```json
    "zigbee2mqtt-module": {
      "locked": {
        "lastModified": 1797262156,
        "narHash": "sha256-zEXNyWDvtmcdnaJOg5bNxU/iyY+JXoBGBY+J8PtYNjE=",
        "owner": "matdibu",
        "repo": "nixpkgs",
        "rev": "d4e666f740bde8aff82c9615b29a0ef328426a6c",
        "type": "github"
      },
      "original": {
        "owner": "matdibu",
        "ref": "zigbee2mqtt-multi-instance",
        "repo": "nixpkgs",
        "type": "github"
      }
    }
```
```nix
{
  inputs,
  config,
  ...
}:
{
  disabledModules = [ "services/home-automation/zigbee2mqtt.nix" ];

  imports = [ "${inputs.zigbee2mqtt-module}/nixos/modules/services/home-automation/zigbee2mqtt.nix" ];

  services = {
    zigbee2mqtt = {
      instances = {
        slzb-mr4u-up = {
          enable = true;
          settings = {
            frontend = {
              enabled = true;
              port = 8080;
            };
            serial = {
              port = "tcp://slzb-mr4u-up.internal:7638";
              baudrate = 115200;
              adapter = "zstack";
              disable_led = false;
            };
            advanced = {
              pan_id = <REDACTED>;
              ext_pan_id = [
                <REDACTED>
              ];
              network_key = [
                <REDACTED>
              ];
              channel = 25;
              transmit_power = 20;
            };
            mqtt = {
              server = "mqtt://127.0.0.1:1883";
              user = "slzb-mr4u-up";
              password = "slzb-mr4u-up";
              base_topic = "zigbee2mqtt/slzb-mr4u-up";
            };
          };
        };
        slzb-mr4u-down = {
          enable = true;
          settings = {
            frontend = {
              enabled = true;
              port = 8081;
            };
            serial = {
              port = "tcp://slzb-mr4u-down.internal:7638";
              baudrate = 115200;
              adapter = "zstack";
              disable_led = false;
            };
            advanced = {
              pan_id = <REDACTED>;
              ext_pan_id = [
                <REDACTED>
              ];
              network_key = [
                <REDACTED>
              ];
              channel = 25;
              transmit_power = 20;
            };
            mqtt = {
              server = "mqtt://127.0.0.1:1883";
              user = "slzb-mr4u-down";
              password = "slzb-mr4u-down";
              base_topic = "zigbee2mqtt/slzb-mr4u-down";
            };
          };
        };
      };
    };
  };

  networking.firewall.allowedTCPPorts = [
    config.services.zigbee2mqtt.instances.slzb-mr4u-up.settings.frontend.port
    config.services.zigbee2mqtt.instances.slzb-mr4u-down.settings.frontend.port
  ];
}
```
had to manually specify some more `advanced` fields
`network_key` and `pan_id` were identical between the two adapters
`ext_pan_id` was set to the ieee address
specifying all of them manually fixed the issues I had with devices trying to connect to both adapters

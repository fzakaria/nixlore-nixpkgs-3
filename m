From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegraf example doesn't generate correct toml file
Date: Tue, 01 Aug 2017 05:56:44 +0000
Message-ID: <27827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27827
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The generator for toml for telegraf using the example provided in the module doesn't give quite the right output.

output generated:
```
[inputs]

[inputs.statsd]
delete_timings = true
service_address = ":8125"

[outputs]

[outputs.influxdb]
database = "telegraf"
urls = ["http://localhost:8086"]

```
Output expected:
```
[[inputs.statsd]]
delete_timings = true
service_address = ":8125"
[[outputs.influxdb]]
database = "telegraf"
urls = ["http://localhost:8086"]
```


### Steps to reproduce

nix configuration:
```
    services.telegraf = {
      enable = true;
      extraConfig = {
        outputs = {
          influxdb = {
            urls = ["http://localhost:8086"];
            database = "telegraf";
          };
        };
        inputs = {
          statsd = {
            service_address = ":8125";
            delete_timings = true;
          };
        };
      };
    };
```

## Technical details

* System: 17.03.1482.1b57bf274a (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.03.1482.1b57bf274a"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27827

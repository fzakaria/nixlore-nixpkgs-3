From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: InfluxDB exits right after start with collectd configured
Date: Sat, 28 Jan 2017 22:54:03 +0000
Message-ID: <22242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22242
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On 16.09, InfluxDB cannot be enabled successfully with collectd configured.

### Steps to reproduce

1. Add this to `configuration.nix`:
```nix
{
  services.influxdb = {
    enable = true;
    extraConfig = {
      logging.level = "debug";
      collectd = [{
        enabled = true;
        port = influxdbCollecdPort;
        database = "collectd";
      }];
    };    
  };
}
```
2. Make sure `/var/db/influxdb` does not exist (clean start).
3. Run `nixos-rebuild switch`
4. `journal -u influxdb.service`:
```
Jan 28 22:46:35 michalrus_com systemd[1]: Starting InfluxDB Server...
Jan 28 22:46:35 michalrus_com influxd[5883]:  8888888           .d888 888                   8888888b.  888888b.
Jan 28 22:46:35 michalrus_com influxd[5883]:    888            d88P"  888                   888  "Y88b 888  "88b
Jan 28 22:46:35 michalrus_com influxd[5883]:    888            888    888                   888    888 888  .88P
Jan 28 22:46:35 michalrus_com influxd[5883]:    888   88888b.  888888 888 888  888 888  888 888    888 8888888K.
Jan 28 22:46:35 michalrus_com influxd[5883]:    888   888 "88b 888    888 888  888  Y8bd8P' 888    888 888  "Y88b
Jan 28 22:46:35 michalrus_com influxd[5883]:    888   888  888 888    888 888  888   X88K   888    888 888    888
Jan 28 22:46:35 michalrus_com influxd[5883]:    888   888  888 888    888 Y88b 888 .d8""8b. 888  .d88P 888   d88P
Jan 28 22:46:35 michalrus_com influxd[5883]:  8888888 888  888 888    888  "Y88888 888  888 8888888P"  8888888P"
Jan 28 22:46:35 michalrus_com influxd[5883]: [run] 2017/01/28 22:46:35 InfluxDB starting, version unknown, branch unknown, commit unknown
Jan 28 22:46:35 michalrus_com influxd[5883]: [run] 2017/01/28 22:46:35 Go version go1.7.4, GOMAXPROCS set to 1
Jan 28 22:46:35 michalrus_com influxd[5883]: [run] 2017/01/28 22:46:35 Using configuration at: /nix/store/f4yg0da2z6r9nfj5b0763ayxy8p86cl7-config.toml
Jan 28 22:46:35 michalrus_com influxd[5883]: [store] 2017/01/28 22:46:35 Using data dir: /var/db/influxdb/data
Jan 28 22:46:35 michalrus_com influxd[5883]: [subscriber] 2017/01/28 22:46:35 opened service
Jan 28 22:46:35 michalrus_com influxd[5883]: [monitor] 2017/01/28 22:46:35 Starting monitor system
Jan 28 22:46:35 michalrus_com influxd[5883]: [monitor] 2017/01/28 22:46:35 'build' registered for diagnostics monitoring
Jan 28 22:46:35 michalrus_com influxd[5883]: [monitor] 2017/01/28 22:46:35 'runtime' registered for diagnostics monitoring
Jan 28 22:46:35 michalrus_com influxd[5883]: [monitor] 2017/01/28 22:46:35 'network' registered for diagnostics monitoring
Jan 28 22:46:35 michalrus_com influxd[5883]: [monitor] 2017/01/28 22:46:35 'system' registered for diagnostics monitoring
Jan 28 22:46:35 michalrus_com influxd[5883]: [cluster] 2017/01/28 22:46:35 Starting cluster service
Jan 28 22:46:35 michalrus_com influxd[5883]: [shard-precreation] 2017/01/28 22:46:35 Starting precreation service with check interval of 10m0s, advance period of 30m0s
Jan 28 22:46:35 michalrus_com influxd[5883]: [snapshot] 2017/01/28 22:46:35 Starting snapshot service
Jan 28 22:46:35 michalrus_com influxd[5883]: [copier] 2017/01/28 22:46:35 Starting copier service
Jan 28 22:46:35 michalrus_com influxd[5883]: [admin] 2017/01/28 22:46:35 Starting admin service
Jan 28 22:46:35 michalrus_com influxd[5883]: [admin] 2017/01/28 22:46:35 Listening on HTTP: [::]:8083
Jan 28 22:46:35 michalrus_com systemd[1]: influxdb.service: Main process exited, code=exited, status=1/FAILURE
Jan 28 22:48:05 michalrus_com systemd[1]: influxdb.service: Start-post operation timed out. Stopping.
Jan 28 22:48:05 michalrus_com systemd[1]: Failed to start InfluxDB Server.
Jan 28 22:48:05 michalrus_com systemd[1]: influxdb.service: Unit entered failed state.
Jan 28 22:48:05 michalrus_com systemd[1]: influxdb.service: Failed with result 'timeout'.
```
The last debug message before exit isn’t really helpful. I’ve checked and the port is free and bindable.

## Technical details

* System: 16.09.1589.4281374 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.1589.4281374"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22242

From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tahoe-LAFS service module is broken
Date: Thu, 27 Apr 2017 16:59:28 +0000
Message-ID: <25273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25273
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In the generated  pre-start script for introducers, the command
```
tahoe create-introducer /var/db/tahoe-lafs/<foo>
```
is executed. However, doing this manually returns:
```
tahoe create-introducer /var/db/tahoe-lafs/a
Usage:  tahoe [global-options] create-introducer [options] NODEDIR
(use 'tahoe --help' to view global options)

Options:
      --hide-ip            prohibit any configuration that would reveal the
                           node's IP address
      --tor-launch         Launch a tor instead of connecting to a tor control
                           port.
      --i2p-launch         (future) Launch an I2P router instead of connecting
                           to a SAM API port.
  -C, --basedir=           Specify which Tahoe base directory should be used.
      --location=          Server location to advertise (e.g.
                           tcp:example.org:12345)
      --port=              Server endpoint to listen on (e.g. tcp:12345, or
                           tcp:12345:interface=127.0.0.1.
      --hostname=          Hostname to automatically set --location/--port when
                           --listen=tcp
      --listen=            Comma-separated list of listener types
                           (tcp,tor,i2p,none). [default: tcp]
      --tor-control-port=  Tor's control port endpoint descriptor string (e.g.
                           tcp:127.0.0.1:9051 or unix:/var/run/tor/control)
      --tor-executable=    The 'tor' executable to run (default is to search
                           $PATH).
      --i2p-sam-port=      I2P's SAM API port endpoint descriptor string (e.g.
                           tcp:127.0.0.1:7656)
      --i2p-executable=    (future) The 'i2prouter' executable to run (default
                           is to search $PATH).
      --version            
      --help               Display this help and exit.

Create a Tahoe-LAFS introducer.

/nix/store/d1i72m7mj3cbs0p0lawfalkfvzp29dxr-tahoe-lafs-1.12.1/bin/tahoe:  --listen=tcp requires --hostname=
```
As the error specifies, apparently --listen=tcp implies that one needs to specify `--hostname` with some valid value.

## Technical details

* System: 17.03.git.aa03833 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25273

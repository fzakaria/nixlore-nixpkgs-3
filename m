From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Sat, 19 Jun 2021 18:32:49 +0000
Message-ID: <38161.c864446979@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-864446979
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built the derivation posted by @baronleonardo by including `(import ./cockpit.nix)` in my `environment.systemPackages`. It built successfully, producing `/nix/store/dr8q3dwm7pz4p2nbn5v7xg08n5973ixz-cockpit-244.1`.

The output includes many things for `/etc` like systemd units that do not get installed on the system - I'm wondering if these should be symlinked in as-is, or do they need to be converted to Nix?

```
root@pluto /nix/store/dr8q3dwm7pz4p2nbn5v7xg08n5973ixz-cockpit-244.1/etc# find .
.
./motd.d
./motd.d/cockpit
./cockpit
./cockpit/machines.d
./cockpit/ws-certs.d
./issue.d
./issue.d/cockpit.issue
./systemd
./systemd/cockpit.socket
./systemd/cockpit-motd.service
./systemd/cockpit.service
./systemd/cockpit-wsinstance-https@.socket
./systemd/cockpit-wsinstance-https-factory.socket
./systemd/cockpit-wsinstance-http-redirect.service
./systemd/cockpit-wsinstance-http.service
./systemd/cockpit-wsinstance-https@.service
./systemd/cockpit-wsinstance-http-redirect.socket
./systemd/cockpit-wsinstance-https-factory@.service
./systemd/system-cockpithttps.slice
./systemd/cockpit-wsinstance-http.socket
```

Most systemd units look OK but `cockpit.socket` will need a fix to replace a reference to `/bin/ln`:
```
ExecStartPost=-/bin/ln -snf active.motd /run/cockpit/motd
ExecStopPost=-/bin/ln -snf inactive.motd /run/cockpit/motd
```

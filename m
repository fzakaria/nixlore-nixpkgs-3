From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containers that require networking during startup fail
Date: Thu, 08 Sep 2016 14:07:20 +0000
Message-ID: <18440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18440
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently the host side of the networking is setup during `ExecStartPost`. That means that networking is only available **after** the container finished startup.
If the container has a service that **requires** routable networking configured to be part of it's `default.target`, the startup will wait for the routes to be created and the routes will wait for the startup to finish, resulting in a deadlock and eventually container startup timeout.
## Use case

A container that uses the `acme` client
### Steps to reproduce
- Add to `configuration.nix`:

```
containers.test = {
  privateNetwork=true;
  hostAddress = '10.1.1.1';
  localAddress = '10.1.1.2';
  autoStart = true;
  config = {config,pkgs,...}: {
    security.acme.certs."example.com" = { };
  };
};
```
- nixos-rebuild switch
## Technical details
- System: Gorilla
- Nix version: 1.11.4
- Nixpkgs version: master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18440

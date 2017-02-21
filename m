From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: munin-node service: apc_nis plugin is enabled and throws errors
Date: Tue, 21 Feb 2017 15:06:00 +0000
Message-ID: <23049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23049
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I enable munin, the `apc_nis` plugin gets enabled automatically and is periodically throwing errors:
```
Error output from apc_nis:
Could not create socket: Connection refused
Service 'apc_nis' exited with status 111/0.
```
According to the plugin description, „apc_nis - Plugin to monitor APC UPS via the nis port of apcupsd“. I don't have any UPS running, though. Any idea why this plugin is enabled automatically, or how to disable it? Should I report that as an upstream bug?

### Steps to reproduce
`services.munin-node.enable = true;`


## Technical details

* System: NixOS 17.03pre101636.183eeb3 (Gorilla)
* Nix version:  nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03pre101636.183eeb3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23049

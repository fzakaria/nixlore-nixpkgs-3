From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pptp missing /bin/ip
Date: Fri, 10 Nov 2017 05:20:29 +0000
Message-ID: <31468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31468
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

PPTP seems to miss `/bin/ip`. Not sure if it's critical though.

### Steps to reproduce

When I try to connect to PPTP VPN with the network manager, I see the following line in `journalctl -u network-manager`:
```
NetworkManager[1087]: sh: /bin/ip: No such file or directory
```
Also, if I just run `sudo pptp domain.com`, I see
```
$ sudo pptp domain.com
sh: /bin/ip: No such file or directory
sh: /bin/ip: No such file or directory
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ nixos-version
18.03.git.66b63d2 (Impala)
```
* Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.15
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"18.03.git.66b63d2f5a4"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
$ grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31468

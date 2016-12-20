From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nginx: does not start when ipv6 is disabled
Date: Tue, 20 Dec 2016 15:18:42 +0000
Message-ID: <21308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21308
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When disabling ipv6 the nginx server does not start up anymore with
```
[emerg] 14186#0: socket() [::]:80 failed (97: Address family not supported by protocol)
```
Issue occurs because `listen [::]:80` is always used https://github.com/NixOS/nixpkgs/blob/release-16.09/nixos/modules/services/web-servers/nginx/default.nix#L83 . the issue can be resolved by checking if network.enableIPv6 is false before setting the config.

### Steps to reproduce
```
services.nginx = {
  enable = true;
  virtualHosts.test.location."/".proxyPass = "http://localhost:8080";
};
networking.enableIPv6 = false;
boot.kernelParams = [ "ipv6.disable=1" ];
```

## Technical details

* System: 16.09.git.f52eaf4 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.git.f52eaf4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21308

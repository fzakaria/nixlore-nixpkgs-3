From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Thu, 20 Apr 2017 07:57:56 +0000
Message-ID: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When deploying a machine with lots of keys, the deploy fails with a bash "argument list too long" error.

### Steps to reproduce
Create 2 nix files as explained in the sample from the manual:
test.nix:
```
{
  network.description = "Web server";
  webserver =
    { config, pkgs, ... }:
    { services.httpd.enable = true;
      services.httpd.adminAddr = "alice@example.org";
      networking.firewall.allowedTCPPorts = [ 80 ];
    };
}
```
test-servers.nix:
```
webserver =
  { config, pkgs, ... }:
  {
    deployment.targetEnv = "virtualbox";
    deployment.virtualbox.memorySize = 1024; # megabytes
    deployment.virtualbox.vcpu = 2; # number of cpus
    };
  }
```
Add a lot of keys to test-servers.nix, in the form below (example)
```
    deployment.keys."phpmyadmin.password" = {
      text = fileContents (./keys/phpmyadmin.password);
      group = "keys";
      permissions = "0640";
    };
```
Create a new deployment:
```
$ nixops create -dtest test.nix test-servers.nix
```
The build never succeeds
```
$ nixops deploy -dtest --build-only:
building path(s) ‘/nix/store/lv40g4brdfa187x3h08jbxgwrs12gmpm-nixos-system-webserver-17.03.890.ce3ab704b2’
while setting up the build environment: executing ‘/nix/store/86blj9iqyxwmdgkn3dyrpib1gkbmz91v-bash-4.4-p5/bin/bash’: Argument list too long
builder for ‘/nix/store/apmw3a1pb7imlw7p6vls9hs6glj4n44h-nixos-system-webserver-17.03.890.ce3ab704b2.drv’ failed with exit code 1
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  **17.03.890.ce3ab704b2 (Gorilla)**
* Nix version: (run `nix-env --version`)
  **nix-env (Nix) 1.11.8**
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  **17.03.890.ce3ab704b2**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25057

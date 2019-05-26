From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Example for services.syncthing.declarative.devices is incorrect
Date: Sun, 26 May 2019 03:20:15 +0000
Message-ID: <62074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62074
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The new option `services.syncthing.declarative.devices` has the example:
```
          example = [
            {
              name = "bigbox";
              id = "7CFNTQM-IMTJBHJ-3UWRDIU-ZGQJFR6-VCXZ3NB-XUH3KZO-N52ITXR-LAIYUAU";
              addresses = [ "tcp://192.168.0.10:51820" ];
            }
          ];
```
This is a list of attrsets, but this doesn't match the type, which is `types.attrsOf (types.submodule ...`

Also, it would be nice to have an example config for `services.syncthing.declarative.folders` as well.

Besides this, the new declarative configuration options for syncthing have been working well for me. Thanks for including them.

CC @Lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62074

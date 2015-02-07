From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A stop job is running for Container
Date: Sat, 07 Feb 2015 09:42:26 +0000
Message-ID: <6212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6212
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm using declarative NixOS containers, and everytime I reboot, systemd waits 1min 30s with the following message:

```
A stop job is running for Container '{name}' ({elapsed} / 1min 30s)
```

However if I run `nixos-container stop {name}; reboot`, it's instantaneous.

I'm using the `unstable` channel. Here's the minimal configuration to reproduce:

``` nix
{ config, pkgs, ... }: {
  # Hardware, GRUB, networking, users.

  containers.web = {
    autoStart = true;

    config = { config, pkgs, ... }: {
      services.httpd = {
        enable = true;
        adminAddr = "admin@example.com";
      };
    };
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6212

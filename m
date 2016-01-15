From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to upgrade declarative nixos container.
Date: Fri, 15 Jan 2016 02:49:24 +0000
Message-ID: <12396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12396
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a container defined in my nixos configuration.conf

```
  containers.test = {
    autoStart = true;
    privateNetwork = true;
    hostAddress = "10.137.137.1";
    localAddress = "10.137.137.3";
    config = { configs, pkgs, ... }: {
      system.stateVersion = "unstable";
      system.defaultChannel = "https://nixos.org/channels/unstable";
      boot.isContainer = true;
      networking.hostName = "test";
      networking.useDHCP = false;
      environment.systemPackages = with pkgs; [ bash hello ];
    };
  };
```

I have tried to make the container upgrade from 15.09 to unstable but it does not seem to work.  I also tried adding the channel and upgrading from within the container but this also fails because there is not a configuration.nix in the container.

What is the proper way to do this.  My goal is to run unstable containers inside of my stable nixos installation

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12396

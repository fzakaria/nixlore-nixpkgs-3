From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: networking does not restart successfully
Date: Wed, 03 Sep 2014 22:42:10 +0000
Message-ID: <3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3959
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is config i use:

```
      # we already have router
      networking.firewall.enable = false;
      networking.bridges = {
        br0.interfaces = [ "eth0" ];
      };
      networking.useDHCP = false;
      networking.interfaces = {
        br0 = {
          ipAddress = "192.168.231.100";
          prefixLength = 24;
        };
      };
      networking.nameservers = ["192.168.231.1" "8.8.8.8" "4.4.4.4"];
      networking.defaultGateway = "192.168.231.1";

      services.udev.extraRules = ''
        ACTION=="add", SUBSYSTEM=="net", ATTR{address}=="bc:5f:f4:9b:46:d6", NAME="eth0"
      '';
```

and whenever networking restarts, server gets offline and i have to manually restart it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3959

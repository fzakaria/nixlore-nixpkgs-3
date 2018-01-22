From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepalived module completeness
Date: Mon, 22 Jan 2018 15:10:48 +0000
Message-ID: <34145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34145
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/keepalived/default.nix misses for example `virtual_server` blocks. (http://www.keepalived.org/doc/configuration_synopsis.html)

It is possible to work around this using extraConfig.

Automated firewall configuration is missing too for networks supporting multicast. 
```
# iptables -I INPUT -i eth0 -d 224.0.0.0/8 -p vrrp -j ACCEPT
# iptables -I OUTPUT -o eth0 -d 224.0.0.0/8 -p vrrp -j ACCEPT
```

### Steps to reproduce
See master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34145

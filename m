From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: for nixos-rebuild, old value of firewall.extraStopCommands should be used.
Date: Sat, 26 Dec 2015 19:14:40 +0000
Message-ID: <11966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11966
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a pair of commands in firewall.extra{Start,Stop}Commands. They look like this now

```
      extraCommands = ''
        iptables -t nat -A POSTROUTING -s 10.8.0.0/24 -o enp0s3 -j MASQUERADE
      '';
      extraStopCommands = ''
        iptables -t nat -D POSTROUTING -s 10.8.0.0/24 -o enp0s3 -j MASQUERADE
      '';
```

and they used to look like this (different interface name)

```
      extraCommands = ''
        iptables -t nat -A POSTROUTING -s 10.8.0.0/24 -o eth0 -j MASQUERADE
      '';
      extraStopCommands = ''
        iptables -t nat -D POSTROUTING -s 10.8.0.0/24 -o eth0 -j MASQUERADE
      '';
```

when I did nixos-rebuild switch, the old rule was not taken down correctly. My (unconfirmed) suspicion is that the new value of extraStopCommands was used, which didn't work because it doesn't match the rule that the old value of extraStartCommands added.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11966

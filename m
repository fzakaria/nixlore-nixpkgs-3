From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When creating a bridge interface, the bridge doesn't appear
Date: Tue, 14 Jun 2016 17:43:45 +0000
Message-ID: <16230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16230
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am configuring a new nixOS system. My machine has two ethernet interfaces (`enp3s0` and `enp4s0`) and one wireless interface (`wlp5s0`). I want to bridge the wireless with one of the ethernets, so in my configuration.nix I add:

```
networking = {
    ...
    bridges.br0.interfaces = [ "enp4s0" "wlp5s0" ];
    ...
```

and run `nixos-rebuild switch`.

I observe in the output that, among other things, a
`/nix/store/z18i1q0r4i2bn0vkpcz45d10nn0628nf-unit-br0-netdev.service/br0-netdev.service`
is created. However, `ifconfig` does not show the new bridge interface.

If I manually run:
`systemctl start br0-netdev.service`

the bridge interface appears.

Probably I am doing something wrong, but I would have expected the bridge to appear immediately as a result of `nixos-rebuild switch`.

Can anyone help?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16230

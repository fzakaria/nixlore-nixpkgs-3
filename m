From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireguard - waiting for DNS before trying to start the interface
Date: Mon, 16 Oct 2017 06:42:38 +0000
Message-ID: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have wireguard installed and I use a domain name for the connection to the wireguard server. Problem is, that upon boot, wg doesn't seem to wait for dns resolution and hence starting the interface fails.

### Steps to reproduce

Add wireguard client configuration like:
```
    # Enable Wireguard
    networking.wireguard.interfaces = {
        wg0 = {
            ips = [ "10.10.0.2/24" ];
            peers = [ {
                allowedIPs = [ "10.10.0.0/24" ];
                endpoint = "wireguard.server.tld:51820";
                publicKey = "yaddayaddayadda";
                persistentKeepalive = 25;
            } ];
            privateKey = "anotheryadda";
        };
    };
```
And often - not always - I get journalctl entries like this
```
Okt 16 08:27:14 subi ip[6066]: Cannot find device "wg0"
Okt 16 08:27:14 subi kernel: wireguard: WireGuard 0.0.20171005 loaded. See www.wireguard.com for information.
Okt 16 08:27:14 subi kernel: wireguard: Copyright (C) 2015-2017 Jason A. Donenfeld <Jason@zx2c4.com>. All Rights Reserved.
Okt 16 08:27:14 subi polkitd[6128]: Started polkitd version 0.113
Okt 16 08:27:14 subi wg[6233]: Name or service not known: `wireguard.server.tld:51820`
Okt 16 08:27:14 subi systemd[1]: wireguard-wg0.service: Main process exited, code=exited, status=1/FAILURE
Okt 16 08:27:14 subi systemd[1]: Failed to start WireGuard Tunnel - wg0.
Okt 16 08:27:14 subi systemd[1]: wireguard-wg0.service: Unit entered failed state.
Okt 16 08:27:14 subi systemd[1]: wireguard-wg0.service: Failed with result 'exit-code'.
```
From what I read is that it can't resolve the dns properly.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

`18.03pre117886.874a3c033c (Impala)`

* Nix version: (run `nix-env --version`)

`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)

`"18.03pre117939.3ee33f35f8"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30459

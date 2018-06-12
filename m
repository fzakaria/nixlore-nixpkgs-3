From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireguard Interface Setup should be more resilient & user friendly
Date: Tue, 12 Jun 2018 01:08:48 +0000
Message-ID: <41874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41874
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This configuration: https://github.com/colemickens/nixcfg/blob/5bedc2f1bf6478146cb2ea10c7cf57013c3782e7/devices/chimera/network.nix

```
    wireguard.interfaces = {
      wg0 = {
        ips = [ "10.100.0.1/24" ];
        listenPort = 51820;
        privateKeyFile = "/secrets/wireguard/chimera/server_private_key";

        peers = [
          { # xeep
            publicKey = "uOu3d86RHVQRbLtd912Tb/iXk+BCRsN5PZa3cOJSEDE=";
            allowedIPs = [ "10.100.0.2/32" ];
          }
        ];
      };
    };
```

## results in:

```
warning: the following units failed: wireguard-wg0.service

● wireguard-wg0.service - WireGuard Tunnel - wg0
   Loaded: loaded (/nix/store/8w7rx2n69n7md5jx98b5285s2wijkdaz-unit-wireguard-wg0.service/wireguard-wg0.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Mon 2018-06-11 18:05:53 PDT; 24ms ago
  Process: 3699 ExecStart=/nix/store/z5506pp1y9qzkv8v57xi03rxfw3f6li2-unit-script/bin/wireguard-wg0-start (code=exited, status=2)
 Main PID: 3699 (code=exited, status=2)

Jun 11 18:05:53 chimera systemd[1]: Starting WireGuard Tunnel - wg0...
Jun 11 18:05:53 chimera wireguard-wg0-start[3699]: RTNETLINK answers: File exists
Jun 11 18:05:53 chimera systemd[1]: wireguard-wg0.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Jun 11 18:05:53 chimera systemd[1]: wireguard-wg0.service: Failed with result 'exit-code'.
Jun 11 18:05:53 chimera systemd[1]: Failed to start WireGuard Tunnel - wg0.
warning: error(s) occurred while switching to the new configuration
```

If you poke around in the configuration I linked, you should see that I disable NetworkManager and use a static configuration for my main NIC.

I can't think of anything special in my config or with this machine that would affect my usage of Wireguard, but I'm also new to using Wireguard.

I'm currently on nixpkgs with a few of my own commits on top of `channels/nixos-unstable`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`                                                                                                                                                                                                                                                                                                                                                                                                                 - host os: `Linux 4.16.11, NixOS, 18.09.git.9d3375e (Jellyfish)`                                                                                                                                                                                                                                                                                                                                                                           - multi-user?: `yes`                                                                                                                                                                                                                                                                                                                                                                                                                       - sandbox: `no`                                                                                                                                                                                                                                                                                                                                                                                                                            - version: `nix-env (Nix) 2.0.2`                                                                                                                                                                                                                                                                                                                                                                                                           - nixpkgs: `/etc/nixpkgs`                                                                                                                                                                                                                                                                                                                                                                                                                                                 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41874

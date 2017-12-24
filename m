From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Networking NAT is not working with firewall enabled
Date: Sun, 24 Dec 2017 12:08:30 +0000
Message-ID: <33030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33030
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to setup a router with NAT.
Network Address Translation is not working with `networking.firewall.enable = true;`, but it works with `networking.firewall.enable = false;`.

### Steps to reproduce
My settings:

``` nix
{

networking = {
  networkmanager.enable = true;
  firewall = {
    enable = true;
    allowPing = true;
    allowedTCPPorts = [ 22 ];
    allowedUDPPorts = [ ];
    logRefusedConnections = true;
    logRefusedPackets = true;
    extraCommands = ''
      iptables  -I INPUT -p tcp -m tcp --dport 22 ! -s 192.168.1.1/24 -j nixos-fw-log-refuse
    '';
  };
  nat = {
    enable = true;
    internalInterfaces = [ "enp3s0" ];
    externalInterface = "enp2s0";
    internalIPs = [ "192.168.1.1/24" ];
  };
};

}
```

> `192.168.1.1` is the IP of the router I am trying to setup

On another machine:
- `ip r add 8.8.8.8 via 192.168.1.1`
- `mtr 8.8.8.8`

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.70, NixOS, 18.03pre-git (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/store/pgi61hdwa4jl0dvq3dqbhli6r955br01-nixpkgs-5b6c5964b088997d9600dd8b4f21033aefb5f067`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33030

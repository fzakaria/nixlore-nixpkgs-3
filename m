From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Mon, 21 May 2018 08:48:44 +0000
Message-ID: <39142.c390593065@nixpkgs.nixlore.dev>
In-Reply-To: <39142@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#issuecomment-390593065
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Also, please, move the example to `networking.networkmanager.dispatcherScripts`. There is an implicit convention to make examples easy to copy-paste for newcomers. It isn't very obvious from manual that you require two sets of parenthesis for example to work...

See examples
https://nixos.org/nixos/options.html#networking.firewall.allowedtcpportranges
https://nixos.org/nixos/options.html#users.users

2. I can't get it working. What's wrong with my setup?

`/tmp/config.nix`

```
{ pkgs, ... }: {

  users.extraUsers.root.initialPassword = "111";
  users.mutableUsers = false;

  networking.networkmanager.enable = true;
  networking.networkmanager.dispatcherScripts = [
    {
      source = pkgs.writeText "upHook" ''
        if [ "$2" != "up" ]; then
            logger "exit: event $2 != up"
        fi

        # coreutils and iproute are in PATH too
        logger "Device $DEVICE_IFACE coming up"
      '';
    }
  ];
}
```
I do run
```
rm -rf nixos.qcow2
NIX_PATH=nixpkgs=$PWD:nixos-config=/tmp/config.nix nixos-rebuild build-vm
/nix/store/vpizxjn70q7440i1nls2895q7fvr1xrq-nixos-vm/bin/run-nixos-vm
```
I have the script installed in `/etc/NetworkManager/dispatcher.d/03userscript0001` with 544 mode.
I try to restart interface `ifconfig eth0 down` and up, but I don't see my hook logs in `journalctl -u network-manager.service`.

From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override Wireguard unit?
Date: Mon, 26 Jun 2017 01:29:02 +0000
Message-ID: <26801.c310942982@nixpkgs.nixlore.dev>
In-Reply-To: <26801@nixpkgs.nixlore.dev>
References: <26801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26801#issuecomment-310942982
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do not want to use the generated unit, then there is no point in setting any `networking.wireguard` setting, as these settings are only used generate the systemd unit.

So if the generated unit doesn't match your needs, you can just go with a custom one like:

```nix
  systemd.services.wireguard = {
    description = "WireGuard Client";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = [
        "${pkgs.iproute}/bin/ip netns add vpn0"
        ...
      ];
      ExecStop = [
        "${pkgs.iproute}/bin/ip -n vpn0 link set enp3s0 down"
        ...
      ];
    };
  };
```

The wireguard module basically generate a generic systemd unit like the one above according to the `networking.wireguard` settings.

Also, if you go with the custom unit, do not forget to add the wireguard kernel module explicitly in `configuration.nix`:

```nix
  boot.extraModulePackages = [ config.boot.kernelPackages.wireguard ];
```

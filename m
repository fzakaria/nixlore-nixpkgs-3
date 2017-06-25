From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override Wireguard unit?
Date: Sun, 25 Jun 2017 09:01:17 +0000
Message-ID: <26801.c310891213@nixpkgs.nixlore.dev>
In-Reply-To: <26801@nixpkgs.nixlore.dev>
References: <26801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26801#issuecomment-310891213
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`preSetup` and `postSetup` can be used for all the `ExecStart` commands that are not run by default, for example:

```nix
  networking.wireguard = {
    wg0 = {
      ips = [ "192.168.20.4/24" ];
      privateKey = "yAnz5TF+lXXJte14tji3zlMNq+hd2rYUIgJBgB3fBmk=";
      peers = [
        { allowedIPs = [ "192.168.20.1/32" ];
          publicKey  = "xTIBA5rboUvnH4htodjb6e697QjLERt1NAB4mZqp8Dg=";
          endpoint   = "demo.wireguard.io:12913"; }
      ];
      preSetup = [
        "${pkgs.iproute}/bin/ip netns add vpn0"
        "${pkgs.iproute}/bin/ip set enp3s0 down"
        ...
      ];
      postSetup = [
        "${pkgs.dnscrypt-proxy}/bin/dnscrypt-proxy /etc/dnscrypt-proxy.conf"
      ];
    };
  };
```

> Maybe add option for custom unit? If this option not found, use default unit.

The whole point of the module is to abstract the systemd unit creation so I think it would not make much sense to add a such option.
But you can easily create a custom systemd unit in `configuration.nix` by adding an entry in `systemd.services`, eg:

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

Hope that helps.

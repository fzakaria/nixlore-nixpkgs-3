From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override Wireguard unit?
Date: Mon, 26 Jun 2017 00:28:03 +0000
Message-ID: <26801.c310938710@nixpkgs.nixlore.dev>
In-Reply-To: <26801@nixpkgs.nixlore.dev>
References: <26801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26801#issuecomment-310938710
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If i want use wireguard with my own systemd unit, i can comment this line and use new unit from systemd.services.wireguard? Right?

You don't even need to comment that.
```nix
  config = mkIf (cfg.interfaces != {}) {

    boot.extraModulePackages = [ kernel.wireguard ];
    environment.systemPackages = [ pkgs.wireguard ];

    systemd.services = mapAttrs' generateUnit cfg.interfaces;

  };
```
The config is applied if the condition in the `mkIf` evaluates to `true`. The condition is `cfg.interfaces != {}`, so if there are no `networking.wireguard` interfaces configured, the module will not generate any unit.

You can check the value of `networking.wireguard` value by running the following command:
```
$ nixos-option networking.wireguard.interfaces
Value:
{ }

Default:
{ }

Example:
{ wg0 = <CODE>; }
```
If its value is `{ }`, then no unit will be generated.

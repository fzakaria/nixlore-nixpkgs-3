From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Thu, 29 Aug 2019 10:33:02 +0000
Message-ID: <49534.c526127674@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-526127674
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having networkd manage interfaces created by nspawn and friends would be nice.
When networkd is enabled, it honors the following files:

```
${pkgs.systemd}/lib/systemd/network/80-container-host0.network
${pkgs.systemd}/lib/systemd/network/80-container-ve.network
${pkgs.systemd}/lib/systemd/network/80-container-vz.network
${pkgs.systemd}/lib/systemd/network/99-default.link
```

On top of that, there's a `/etc/systemd/network/99-main.network` created by `nixos/modules/tasks/network-interfaces-systemd.nix`, and a `/etc/systemd/network/40-vboxnet0.network` created by `nixos/modules/virtualisation/virtualbox-host.nix`

I'm not sure if simply enabling networkd breaks some scenarios.

Things like `nixos/modules/virtualisation/containers.nix` do some shell-based network interface setup. We might need to change some of the logic in there to make use of the native networkd-provided networking - or provide some more explicit configuration in the module if needed.

On top of that, when switching my configuration, `systemd-networkd-wait-online.service` waited a loong time some interfaces to become online - in my case, `vboxnet0`, until it did timeout (the link has no carrier).
`virbr0`, `virbr0-nic` and `docker0` are also in state `configuring`

We might need to add some exclusion rules for things like that too - setting `RequiredForOnline=no` in a specific `.network` file might do the trick.

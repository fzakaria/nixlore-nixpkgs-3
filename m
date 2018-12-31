From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Mon, 31 Dec 2018 11:24:10 +0000
Message-ID: <52411.c450634952@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-450634952
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have set up NixOS with multiple network namespaces in the following way. I prefer OpenVPN, but on occasion I have tested this with WireGuard too.

I keep physical network interfaces in the initial network namespace (I call it `inet`), while launching the desktop and creating virtual interfaces in a new namespace (I call it `vnet`). I also have `nonet` with no interfaces other than loopback.

Relevant bits of configuration:
```nix
{
  services.nscd.enable = false; # Do not let DNS cross namespaces.
  services.dnsmasq.enable = true; # inet DNS
  services.unbound.enable = true; # vnet DNS
  # Use local DNS.
  environment.etc = {
    "resolv.conf".text = "nameserver 127.0.0.1\n";
  };
  # Launch the desktop in vnet.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.displayManager.sddm.extraConfig = ''
    [General]
    Namespaces=/run/netns/vnet
  '';

  systemd.services = {
    # Create namespaces and bind them in /run/netns/.
    ns-inet = nsunit "inet" false;
    ns-nonet = nsunit "nonet" true;
    ns-vnet = nsunit "vnet" true;

    # Launch select services in vnet.
    "user@" = VNET;
    nix-daemon = VNET;
    vboxnet0 = VNET;
    cups = VNET;
    quassel = VNET;
    postgresql = VNET;
    unbound = VNET;
}
```
where
```nix
{
  PN = { PrivateNetwork = "yes"; };
  NSVNET = { JoinsNamespaceOf = "ns-vnet.service"; };
  VNET = { serviceConfig = PN; unitConfig = NSVNET; };

  nsunit = ns: new: {
    description = "ns: " + ns;

    after = [ "run-netns.mount" ];
    wants = [ "run-netns.mount" ];
    wantedBy = [ "network.target" ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = "yes";
    } // (if new then PN else {});

    path = [ pkgs.utillinux ];

    environment = { NS = ns; };
    script = builtins.readFile ./netns.start.sh;
    preStop = builtins.readFile ./netns.stop.sh;
  };
```
`netns.start.sh`:
```sh
test -e /run/netns/"$NS" || touch /run/netns/"$NS"
umount /run/netns/"$NS" || true
mount -o bind /proc/self/ns/net /run/netns/"$NS"
```
`netns.stop.sh`:
```sh
umount /run/netns/"$NS"
rm /run/netns/"$NS"
```

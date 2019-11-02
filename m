From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Sat, 02 Nov 2019 13:08:42 +0000
Message-ID: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When choosing a private network for a container defined declaratively, as well as enable the networking NAT - the container would not have external access.

It only starts to work correctly when I manually add a iptables postrouting `MASQUERADE` rule:
`iptables -t nat -A POSTROUTING -o wlp2s0f0u7 -j MASQUERADE`

Additional info here: https://unix.stackexchange.com/questions/548886/how-to-enable-internet-access-for-nixos-container-with-private-network/550029#550029

The iptables rules generated is (without my workaround / manual fix):
```
sudo iptables -L -v -t nat
Chain PREROUTING (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 nixos-nat-pre  all  --  any    any     anywhere             anywhere            

Chain INPUT (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain OUTPUT (policy ACCEPT 8 packets, 605 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain POSTROUTING (policy ACCEPT 8 packets, 605 bytes)
 pkts bytes target     prot opt in     out     source               destination         
    8   605 nixos-nat-post  all  --  any    any     anywhere             anywhere            

Chain DOCKER (0 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain LIBVIRT_PRT (0 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain nixos-nat-post (1 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 MASQUERADE  all  --  any    wlp2s0f0u8  anywhere             anywhere             mark match 0x1

Chain nixos-nat-pre (1 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 MARK       all  --  ve-+   any     anywhere             anywhere             MARK set 0x1
```

**To Reproduce**
```
    networking.nat.enable = true;
    networking.nat.internalInterfaces = ["ve-+"];
    networking.nat.externalInterface = "wlp2s0f0u8";

  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts =  [ 80 81 443 5900 2049 111 9000  24800 ];
  networking.firewall.trustedInterfaces = [ "ve-+" "ve-nixbincache"];
```

And the container:
```
  containers.nixbincache = {
    privateNetwork = true;
    hostAddress = "192.168.140.10";
    localAddress = "192.168.140.11";

    config = { config, pkgs, ... }:
    {

      environment.systemPackages = with pkgs; [
        traceroute
      ];

      networking.firewall.enable = false;
      networking.firewall.rejectPackets = true;
      networking.firewall.allowedTCPPorts =  [ 80 443 ];
...
```

**Expected behavior**
I expect to have external access (being able to ping my router IP + ping an external internet IP), with the configuration above.

**Metadata**
```
nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.789.7952807791d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.789.7952807791d, unstable-20.03pre194957.bef773ed53f"`
 - channels(chris): `"nixos-19.03.173592.e758436f986, unstable-19.03pre166316.15eb4c361c7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72580

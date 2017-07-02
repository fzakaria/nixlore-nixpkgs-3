From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tinc -netdev systemd service can fail with ioctl(TUNSETIFF): Device or resource busy
Date: Sun, 02 Jul 2017 23:54:11 +0000
Message-ID: <27070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27070
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tinc nixos service currently has [these lines](https://github.com/NixOS/nixpkgs/blob/19c298e97328ee78e639682ec195ce3e820d8387/nixos/modules/services/networking/tinc.nix#L143-L149):

```nix
    networking.interfaces = flip mapAttrs' cfg.networks (network: data: nameValuePair
      ("tinc.${network}")
      ({
        virtual = true;
        virtualType = "${data.interfaceType}";
      })
    );
```

I have found that in rare cases this can lead to the error `ioctl(TUNSETIFF): Device or resource busy`on startup

In particular, the `*-netdev` systemd service created by [`createTunDevice` in `network-interfaces-scripted.nix`](https://github.com/NixOS/nixpkgs/blob/19c298e97328ee78e639682ec195ce3e820d8387/nixos/modules/tasks/network-interfaces-scripted.nix#L200) can fail; it runs [this code](https://github.com/NixOS/nixpkgs/blob/19c298e97328ee78e639682ec195ce3e820d8387/nixos/modules/tasks/network-interfaces-scripted.nix#L213-L215):

```nix
            script = ''
              ip tuntap add dev "${i.name}" \
              ${optionalString (i.virtualType != null) "mode ${i.virtualType}"} \
              user "${i.virtualOwner}"
            '';
```

I suspect that this is because it races with the tinc [systemd service's `tincd` startup](https://github.com/NixOS/nixpkgs/blob/19c298e97328ee78e639682ec195ce3e820d8387/nixos/modules/services/networking/tinc.nix#L183), which itself creates the tun device, so if tinc creates the interface first and starts sending data on it, the `*-netdev` service can't do its `ip tuntap`/`mode` setting on the running device.

Note I'm using tinc 1.1 pre here ([this nixpkgs package](https://github.com/NixOS/nixpkgs/blob/19c298e97328ee78e639682ec195ce3e820d8387/pkgs/tools/networking/tinc/pre.nix)).

As per the [Tinc 1.1 manual](https://www.tinc-vpn.org/documentation-1.1/tinc.pdf) (just before section `9.2 Routes`), tinc is OK with the user creating the interface first (with `ip tuntap add dev`).

However, I think the problem here is that our nixos service's systemd configuration doesn't ensure it runs after that `-netdev` script has finished.

Also, it is not clear to me why `networking.interfaces` was used in the first place. As the manual says:

> On Linux, it is possible to create a persistent tun/tap interface which will continue to exist even
if tinc quit, although this is normally not required.  It can be useful to set up a tun/tap interface
owned by a non-root user, so tinc can be started without needing any root privileges at all.

The typical motivation here is to have tinc run without root priviliges. But our nixos service seem to need that. It [adds a tinc user](https://github.com/NixOS/nixpkgs/blob/19c298e97328ee78e639682ec195ce3e820d8387/nixos/modules/services/networking/tinc.nix#L188-L193) and uses `tincd -U theuser` to drop privileges to that user after it has created the VPN tun network device as root.

So I don't think the `networking.interfaces` is needed, and it seems I can run it all fine without that entry (so far; the error only happens on some of my nixops deploys). @wkennington, could you let me know why you added it in the [original commit](https://github.com/NixOS/nixpkgs/commit/9ddb6c9cc9231cf85c5cdaba3964be2ad63cbcd7#diff-455294f358c7db591da86e8d6edc3712R110)?

---

CC the tinc service commiters @ericsagnes @fadenb @joachifm @tg-x

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27070

From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN not working inside container
Date: Sun, 18 Sep 2016 15:33:06 +0000
Message-ID: <18708.c247854489@nixpkgs.nixlore.dev>
In-Reply-To: <18708@nixpkgs.nixlore.dev>
References: <18708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18708#issuecomment-247854489
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I stumbled upon this in the [manual](http://nixos.org/nixos/manual/index.html#sec-container-networking):

> [Private] networking is implemented using a pair of virtual Ethernet devices. The network interface in the container is called eth0, while the matching interface in the host is called ve-container-name (e.g., ve-foo). **The container has its own network namespace and the CAP_NET_ADMIN capability**, so it can perform arbitrary network configuration such as setting up firewall rules, without affecting or having access to the host’s network.

Which sounded somewhat confusing to me at first, but was made clearer after @Mic92's comment about `systemd-nspawn`. After strolling through the `systemd-nspawn` manual I found:

> --private-network
> Disconnect networking of the container from the host. [...] **If this option is specified, the CAP_NET_ADMIN capability will be added to the set of capabilities the container retains.** [...]

Though `nixos-container` doesn't set `--private-network` directly, but `--network-veth`:

> -n, --network-veth
> Create a virtual Ethernet link ("veth") between host and container. [...] **The --network-veth option implies --private-network.**

So, containers with private network have CAP_NET_ADMIN, containers without don't, meaning OpenVPN should work at least in the former.

After that I've tried to run OpenVPN inside a container with private networking by setting `containers.<name>.privateNetwork = true` and was surprised again. OpenVPN still fails to start with the same error message as above ("Operation not permitted"). Running OpenVPN manually inside the container works:
```
# nixos-container run vpn -- openvpn --config /nix/store/jx60gppis2xs7zgvs29afz5x7nbpj7s0-openvpn-config-main
...
Sun Sep 18 15:25:50 2016 us=747892 Initialization Sequence Completed
```
Not really sure what's going on here...

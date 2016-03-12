From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers with extraModules in host
Date: Sat, 12 Mar 2016 11:26:31 +0000
Message-ID: <13852.c195719569@nixpkgs.nixlore.dev>
In-Reply-To: <13852@nixpkgs.nixlore.dev>
References: <13852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13852#issuecomment-195719569
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you've got several things mixed up here:
- Mixing declarative and imperative containers does not work. Declarative containers are built together with your host configuration. This means after a host rebuild your container will be configured as defined in the host config. After a rebuild within the container it will obey your containers config file. There is no merging or mixing taking place between these config schemes.
- Your containers config completely belongs to `/etc/nixos/configuration.nix` of your container. `extraModules` would belong there as well if there wasn't the following:
- Containers aren't fully emulated virtual machines. They are just another process of your system and do not run their own kernel. If your host kernel understands you ethernet card your container does as well.
- Containers use `veth` devices. Your containers network interface has nothing to do with your host interface. A `veth` device is a virtual ethernet device. These are created in pairs, this means your host sees one and your container the other one. These two device behave as they were two linked ethernet cards. This is a kernel feature and doesn't need any hardware drivers.

The reason why you didn't had network connectivity within your container is likely a different one. On a freshly created container you can examine your network interfaces with `ip link`. If you see an interface in there your interface is recognized and working. This means all drivers are loaded and if something does not work its due network configuration.

The problem is that your container is in a different subnet than your hosts wan and by default your host won't route between these two networks. If it does and your router is properly configured it will block all traffic from your container because it's not part of the routers subnet.

First check if ip forwarding is enabled on your host `sysctl net.ipv4.ip_forward` if not enable it via `sysctl` or by adding this to your host config:

```
kernel.sysctl = {
  "net.ipv4.ip_forward" = true;
  "net.ipv6.conf.all.forwarding" = true;
};
```

Next you can review (`ip route`) and setup your routing table to route between your container and your wan or use NAT to translate the containers IP range to the one used by your wan. The easiest and likely wanted solution for your problem is to use masquerading all traffic from and to your container via NAT. When masqueraded your host machine will rewrite all packages from your container to make them look like they are coming from your host machine. Your router will think it is talking to your host. On the way back packages are rewritten to make them target your containers ip. This is described in the nixos manual over here http://nixos.org/nixos/manual/#sec-container-networking.

**Update**: There is no need to enable ip forwarding manually if you are using nixos config for nat or routing. These options will do this automatically for you.

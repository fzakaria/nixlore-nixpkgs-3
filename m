From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: added missing systemd controls
Date: Sun, 28 Jan 2018 09:47:58 +0000
Message-ID: <34331.c361050590@nixpkgs.nixlore.dev>
In-Reply-To: <34331@nixpkgs.nixlore.dev>
References: <34331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34331#issuecomment-361050590
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My setup is the following :
```
services.openssh.listenAddresses = [
      {
        addr = "X.X.X.X";
        port = 22;
      }
];
networking.interfaces = [
    {
      name = "LAN";
      ip4 = [
        {
          address = "X.X.X.X";
          prefixLength = 24;
        }
      ];
    }
];
networking.useNetworkd = true;
```
In my setup, X.X.X.X is an ip address assigned either on a bridge or a physical interface. 
Im have also configured `networking.useNetworkd = true;` (which may change when the IP addresses are available for binding). I am not using socket activation.

I agree with your comments on socket activation. Also when I remove the `listenAddresses` parameters (sshd binds by default to any/0.0.0.0), it was starting as expected. For loopback addresses, I am not familiar with how the 127.0.0.0/8 loopback is brought up on linux (before systemd ?), but for other loopback interface (through this example https://www.aangelis.gr/blog/2016/04/multiple-loopback-ips-in-arch-linux), sshd might try to bind before it is available.

What first struck me as strange is the fact that the `after=` parameter is set in the current nixos implementation, but the `required=` or `wants=` is not set. They say in the manual https://www.freedesktop.org/software/systemd/man/systemd.unit.html that 
>It is a common pattern to include a unit name in both the After= and Requires= options, in which case the unit listed will be started before the unit that is configured with these options

which is why I added the `requires=` dependency in my patch but at the same time
>After= ensures that the configured unit is started after the listed unit finished starting up 

so it seems `after` should be enough for what we want to do. However (and I just noticed now), the target referenced in the current nixos implementation is `network.target`, which, according to [the systemd manual](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/), is not relevant for IP address binding.

Also, from a theoretical standpoint, we could consider that sshd is useless without network, and so the `requires` dependency make sense.

If we look at the systemd unit for sshd in ArchLinux, they only included `After=network-online.target`. I have also read (in not very reliable sources), that good practice is to use `After=network.target network-online.target` to retain compatibility with older systems (but I think it does not apply to nixos).

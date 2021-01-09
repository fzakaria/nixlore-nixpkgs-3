From: "yash-ahir" <yash-ahir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Sat, 09 Jan 2021 03:26:47 +0000
Message-ID: <52411.c757087357@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-757087357
X-GitHub-Login: yash-ahir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yash-ahir
> I actually use something else
> 
> ```nix
> networking.wg-quick.interfaces = {
>     # "wg0" is the network interface name. You can name the interface arbitrarily.
>     wg0 = {
>       # Determines the IP address and subnet of the server's end of the tunnel interface.
>       address = [ 
>         "10.100.0.1/24"
>         ];
> 
>       # The port that Wireguard listens to. Must be accessible by the client.
>       listenPort = 51820;
> 
>       postUp = ''
>         ${pkgs.iptables}/bin/iptables -t nat -A POSTROUTING -s 10.100.0.0/24 -o enp3s0 -j MASQUERADE
> 
>         # ${pkgs.iptables}/bin/iptables -A FORWARD -i %i -j ACCEPT
>         # ${pkgs.iptables}/bin/iptables -A FORWARD -o %i -j ACCEPT
>         # ${pkgs.iptables}/bin/iptables -t nat -A POSTROUTING -o enp3s0 -j MASQUERADE
>       '';
> 
>       # This undoes the above command
>       postDown = ''
>         ${pkgs.iptables}/bin/iptables -t nat -D POSTROUTING -s 10.100.0.0/24 -o enp3s0 -j MASQUERADE
>         
>         # ${pkgs.iptables}/bin/iptables -D FORWARD -i %i -j ACCEPT
>         # ${pkgs.iptables}/bin/iptables -D FORWARD -o %i -j ACCEPT
>         # ${pkgs.iptables}/bin/iptables -t nat -D POSTROUTING -o enp3s0 -j MASQUERADE
>       '';
> 
>       # Path to the private key file.
>       #
>       # Note: The private key can also be included inline via the privateKey option,
>       # but this makes the private key world-readable; thus, using privateKeyFile is
>       # recommended.
>       privateKeyFile = "...";
> 
>       peers = [
>         ...
>       ];
>     };
>   };
> ```

Welp, although it still doesn't work for me, thanks for the help!

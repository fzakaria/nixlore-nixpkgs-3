From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-container: support bridge and port forwarding for imperative nixos-container
Date: Sun, 04 Dec 2016 05:08:18 +0000
Message-ID: <20869.c264684880@nixpkgs.nixlore.dev>
In-Reply-To: <20869@nixpkgs.nixlore.dev>
References: <20869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20869#issuecomment-264684880
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig As you suggested, I change the configuration set to a list of submodule of (protocol,hostPort,containerPort). Now I changed the config name from `hostPort` to `forwardPorts`, which is well matched with the option with the same name in `services/networking/nat.nix` module.

I've tested this with my local machine: 
With the following declarative container definition: 
```
{
  containers = {
    foo = {
      privateNetwork = true;
      hostAddress = "192.168.100.10";
      localAddress = "192.168.100.11";
      forwardPorts = [ { hostPort = 10011; containerPort = 30011;}
                       { protocol = "tcp"; hostPort = 10012; }
                       { protocol = "udp"; hostPort = 10013; containerPort = 50013; }
                     ];
      autoStart = true;

      config = { config, pkgs, nodes, ... }: {
        networking.firewall.enable = false;
        environment.systemPackages = [ pkgs.traceroute pkgs.telnet ];
      };
    };
    bar = {
      privateNetwork = true;
      hostAddress = "192.168.200.10";
      localAddress = "192.168.200.11";
      forwardPorts = [ { hostPort = 20011; containerPort = 40011; }
                       { hostPort = 20012; containerPort = 40012; } ];
      autoStart = true;

      config = { config, pkgs, nodes, ... }: {
        networking.firewall.enable = false;
        environment.systemPackages = [ pkgs.traceroute pkgs.telnet ];
      };
    };

  };
}
```

I obtain the following port forwarding automatically done with systemd-nspawn.
```
$ sudo iptables -vnL -t nat 
Chain PREROUTING (policy ACCEPT 4 packets, 1327 bytes)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 DNAT       tcp  --  *      *       0.0.0.0/0            0.0.0.0/0            tcp dpt:10011 ADDRTYPE match dst-type LOCAL to:192.168.100.11:30011
    0     0 DNAT       tcp  --  *      *       0.0.0.0/0            0.0.0.0/0            tcp dpt:10012 ADDRTYPE match dst-type LOCAL to:192.168.100.11:10012
    0     0 DNAT       udp  --  *      *       0.0.0.0/0            0.0.0.0/0            udp dpt:10013 ADDRTYPE match dst-type LOCAL to:192.168.100.11:50013
    0     0 DNAT       tcp  --  *      *       0.0.0.0/0            0.0.0.0/0            tcp dpt:20011 ADDRTYPE match dst-type LOCAL to:192.168.200.11:40011
    0     0 DNAT       tcp  --  *      *       0.0.0.0/0            0.0.0.0/0            tcp dpt:20012 ADDRTYPE match dst-type LOCAL to:192.168.200.11:40012
 3199  894K nixos-nat-pre  all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain INPUT (policy ACCEPT 4 packets, 1327 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain OUTPUT (policy ACCEPT 127 packets, 11825 bytes)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 DNAT       tcp  --  *      *       0.0.0.0/0           !127.0.0.0/8          tcp dpt:10011 ADDRTYPE match dst-type LOCAL to:192.168.100.11:30011
    0     0 DNAT       tcp  --  *      *       0.0.0.0/0           !127.0.0.0/8          tcp dpt:10012 ADDRTYPE match dst-type LOCAL to:192.168.100.11:10012
    0     0 DNAT       udp  --  *      *       0.0.0.0/0           !127.0.0.0/8          udp dpt:10013 ADDRTYPE match dst-type LOCAL to:192.168.100.11:50013
    0     0 DNAT       tcp  --  *      *       0.0.0.0/0           !127.0.0.0/8          tcp dpt:20011 ADDRTYPE match dst-type LOCAL to:192.168.200.11:40011
    0     0 DNAT       tcp  --  *      *       0.0.0.0/0           !127.0.0.0/8          tcp dpt:20012 ADDRTYPE match dst-type LOCAL to:192.168.200.11:40012
...
```
(I am showing only relevant parts)

For imperative container, to give multiple port forwarding options, one should give port forwarding option encoded as `systemd-nspawn` convention separated by commas. For example, 
```
nixos-container create foo --port 10000,10001,tcp:10002:20002
```

I am going to run other pre-existing tests and make a test dedicated to this new feature.

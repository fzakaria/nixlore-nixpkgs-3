From: "ram-on" <ram-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos forwardports not working for me
Date: Fri, 30 May 2025 20:35:20 +0000
Message-ID: <28721.c2923428667@nixpkgs.nixlore.dev>
In-Reply-To: <28721@nixpkgs.nixlore.dev>
References: <28721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28721#issuecomment-2923428667
X-GitHub-Login: ram-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug opened in 2017 and it's still here.

### Solution

For future reader, the following configuration worked.  It does 2 things:

1. Forwarding TCP port 5000 to 9000
2. Forwarding UDP port 7777 to 8888

```
boot.kernel.sysctl = {
  "net.ipv4.conf.enp1s0.forwarding" = 1;
};

networking.firewall = {
  enable = true; 
  allowedTCPPorts = [ 5000 9000 ];	
  allowedUDPPorts = [ 7777 8888 ];
};

networking = {
  firewall.extraCommands = ''
      iptables -A PREROUTING -t nat -i enp1s0 -p TCP --dport 5000 -j REDIRECT --to-port 9000
      iptables -A PREROUTING -t nat -i enp1s0 -p UDP --dport 7777 -j REDIRECT --to-port 8888
  '';
};
```

### Caveat

Works when packets are sent from another machine.  Does not work when the packets are sent from the same machine where these rules are installed.

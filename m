From: "tavyc" <tavyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Fri, 23 Sep 2016 20:20:02 +0000
Message-ID: <18842.c249292527@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-249292527
X-GitHub-Login: tavyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2¢ as someone who manages many complex Linux firewalls, and in the process of switching some of them to NixOS.

I would like to have an abstraction layer over tables, chains and rules, so I can split my firewall configuration over multiple Nix files, eg. have a `vpn.nix` define a VPN connection and add some iptables/nftables rules to the relevant chains. Then the NixOS module system would merge all the rules and chains and generate a single text file as input for iptables-restore/nftables, so the ruleset can be loaded atomically.

An example of what I'm thinking about:

``` nix
networking.firewall = {
  ipRules = {

    filter.INPUT = [
      { inputInterface = "eth2"; chain = "dmz"; }
    ];

    filter.dmz = [
      { proto = "tcp"; destinationPort = [ 80 443 ]; target = "ACCEPT"; } # expands to 2 iptables rules
      { allowedTCPPorts = [ 80 443 ]; }  # shortcut for the rule above
    ];

    nat.POSTROUTING = [
      { source = "192.168.0.1/24"; outputInterface = "eth1"; target = "SNAT"; targetArgs = "--to 192.168.7.1"; }
    ];

    mangle.PREROUTING = [
      { source = "10.0.0.1/24"; inputInterface = "eth0"; mark = "0"; target = "MARK"; targetArgs = "--set-mark 0x20"; }
    ];
  };

  ip6Rules = {
    # ...
  };
};
```

The proposal in #12940 would be a step in the right direction for iptables IMO.

However, nftables has a much more expressive language than iptables, and abstracting all its features with Nix would be way overkill.
So let's thin the abstraction and generate the rulesets from text fragments; it would be simpler to implement as a module, and still be nice to the firewall builder.
Something like this:

``` nix
networking.firewall.iptablesRules = {

  filter.INPUT = [
    "-i eth2 -j dmz"
  ];

  filter.dmz = [
    "-p tcp --dport 80 -j ACCEPT"
    "-p tcp --dport 443 -j ACCEPT"
  ];

};
```

Or, for nftables:

``` nix
networking.firewall.nftables = {

  sets.private = ''
    { 192.168.0.0/16, 10.0.0.0/8 }
  '';

  ipRules.filter.input = ''
    ip saddr @private log drop
    iif eth2 jump dmz
  '';

  ipRules.filter.dmz = ''
    tcp dport { 80, 443 } accept
  '';

  ip6Rules.filter.input = "...";

};
```

The existing `allowedTCPPorts` options would generate rules like these so we can keep backwards compatibility and a simple option for basic firewalls.

Let me know what you think.

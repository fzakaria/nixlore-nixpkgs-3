From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Sun, 26 Feb 2017 19:37:34 +0000
Message-ID: <23181.c282580829@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-282580829
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes this is a useful RFC since firewalling seems to be a recurrent topic.

I've been using NixOS only recently for my dedicated webserver hosting all the stuff I need or want to play with. :)
Firewalling was not an issue since my needs were quite simple : incoming 80/tcp and 443/tcp are allowed through `networking.firewall.allowedTCPPorts` and the specific port I use in `services.openssh.ports` is also passed to the firewall.
But clearly I can see the need for more flexibility. Like allowing access to a port from a specific set/range of IP addresses.

_The following are just my opinions and everyone can disagree._ :)


### On the topic of use cases
I think there is a right balance between completeness and usability. For me the sweet spot to aim for would be to cover the needs of workstations, servers and cloud instances. And _I believe_ the more complex networking setups (firewall builders, NixOS on a router machine, lots of NAT rules, ...) are better served with tools like **[Shorewall](http://shorewall.org/)** or **[Ferm](http://ferm.foo-projects.org/)**. These tools already offer the needed layer of abstraction and the possibility to save/restore rulesets to/from files.
That's why I prefer the approach of #22586 over #12940.
If we try to cover advanced firewalling through a NixOS service module I fear that :
- one would end up rewriting Ferm/Shorewall/ufw in Nix ;
- the `firewall.nix` definition would be bloated in no time ;
- it could make setting up simple rules quite difficult because too many subcommands available ;
- `man configuration.nix` or searching for "firewall" on [Nixos.org options page](https://nixos.org/nixos/options.html) won't help much and firewalling would require a manual of its own.

### On the topic of FW engine modularity
I think the code needed to implement every firewall subcommand for `iptables` and `nftables` would be too cumbersome and difficult to read/maintain/evolve. Plus `nftables` may be not mature enough yet, although it seems almost there [1]. Making a better firewall abstraction layer assuming `iptables` seems more of a reachable goal.
But I also want to use `nftables`, so I feel the parallel module proposed in #18842 is a good solution. Provided it clearly assert that one can't use it alongside the 'standard' firewall, which it does.
And when the time comes to make `nftables` the default in NixOS we will just need to rename 1 or 2 nix module definitions and maybe add some code to migrate using `iptables-translate` [2].

### On the topic of interaction with the firewall
Other modules and services should use the NixOS firewall commands when possible. OpenSSH does it. This could be enforce through PR review.
But in the end you can't prevent a program to create dynamic rules at runtime : think `fail2ban` for example. And there will always be a complex service with a good reason for directly calling system commands (Xen-dom0 or else).

### On the topic of atomic ruleset change
I must admit this is a little bit over my head... It seems a proper `iptables-save`/`iptables-restore` to/from a file does the job for a reload. But if you roll back to a previous NixOS generation you don't want to restore dynamic rules out of the context of their creation...
1. Either there is a way to save only the ruleset defined by the NixOS firewall and we reload other services after an `iptables-restore` (service interruption is to be expected) ...
2. ... or we save and restore the whole active ruleset and we rely on the modules to properly handle things in case of a system rollback ?
For example, I don't know how fail2ban behaves if you delete its chains and rules. It is supposed to have a DB for persistence so it should recreate rules after reloading its systemd unit...


### References
[1] https://developers.redhat.com/blog/2016/10/28/what-comes-after-iptables-its-successor-of-course-nftables/
[2] https://wiki.nftables.org/wiki-nftables/index.php/Moving_from_iptables_to_nftables

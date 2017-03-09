From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Thu, 09 Mar 2017 15:04:55 +0000
Message-ID: <23181.c285376159@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-285376159
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @c0bw3b and @CapSel, thank you very much for your awesome feedback and sorry for the late reply...

Some quick notes:

> I think there is a right balance between completeness and usability.

Yeah, that's a good point and feedback from the community really helps here.

I also noticed that I failed to mention some points:

The nixifying of firewall rules wasn't intended to replace existing tools like `ufw`. I agree that we should try to keep it as minimal as possible and I think it would be helpful for the following:
- Make it easier to switch between `iptables` and `nftables`.
- Possibly use it for "services" as described here: https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-271147629 (e.g. when we want to filter source and/or destination IP addresses)
- Implement as many `networking.firewall` options with it as possible (in order to reduce the code redundancy for the different backends, but looking at this again I don't really think that would work out...)

> I think the code needed to implement every firewall subcommand for iptables and nftables would be too cumbersome and difficult to read/maintain/evolve.

Right, that would make no sense...

> `iptables-translate`

Could be helpful, didn't knew about this.

> Other modules and services should use the NixOS firewall commands when possible. OpenSSH does it. This could be enforce through PR review.

Actually they shouldn't (OpenSSH is an exception) and as long as they need simple static rules that isn't much of a problem.
But obviously some modules/programs require dynamic and/or complex rules - I need to rethink this...

> But in the end you can't prevent a program to create dynamic rules at runtime : think fail2ban for example. And there will always be a complex service with a good reason for directly calling system commands (Xen-dom0 or else).

It would probably make sense to introduce an option like `networking.firewall.mutable` and modules like `fail2ban` require (assert) this option to be `true` (while the default might be `false`). The problem is that we can't really have an atomic firewall as long as some other programs or modules are changing rules at runtime. That way at least users who don't need them could have an atomic firewall and we could probably make tools like `fail2ban` write to a file and restore their rules after we reset the firewall. Probably the best solution would be to provide a fake `iptables` tool to these services and e.g. save them to `/var/lib/firewall/...` but that would probably be too complex...

> But if you roll back to a previous NixOS generation you don't want to restore dynamic rules out of the context of their creation...

I guess this is generally problematic but I personally would just reload the rules from the older generation. This might not always be desired but at least it's the purpose of a roll back and since other stuff (like service ports) could have changed as well this is probably the best way not to break anything. But this only covers static rules and we would probably have to reload the dynamic rules (e.g. if we would manage to save them to `/var/lib/firewall/...`) as well (depending on `mutable` or an extra option).

> For example nixos-rebuild would pass maps (associative arrays) with all services, their ports, to user template, and output of this template would be stored as server's firewall configuration. User templates should be as simple as possible leaving "heavy logic" to user nix file that would use templates.

I'm sorry, but I don't really understand this :o

> While implementing solution please don't forget about options for kernel modules like `nf_conntrack_ftp`

Good point.

> I'm new to nixos.

Welcome to the community :smile:

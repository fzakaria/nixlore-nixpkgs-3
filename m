From: "CapSel" <CapSel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Mon, 27 Feb 2017 14:06:19 +0000
Message-ID: <23181.c282729272@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-282729272
X-GitHub-Login: CapSel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that implementation of another firewall frontend would be too complicated. I suggest delegating firewall functionality to some other frontend (ufw perhaps) and using its own language. As another, more advanced, mode just allow plain iptables rules with ability to generate rules by user templates.

For example nixos-rebuild would pass maps (associative arrays) with all services, their ports, to user template, and output of this template would be stored as server's firewall configuration. User templates should be as simple as possible leaving "heavy logic" to user nix file that would use templates.

There can be only one firewall manager at a time. All managers are (should be) aware of services like `fail2ban` or `sshguard`. Usually those services are aware of different firewall managers.

While implementing solution please don't forget about options for kernel modules like `nf_conntrack_ftp` - `ports`. Possibly other modules have similar options.

I'm new to nixos.

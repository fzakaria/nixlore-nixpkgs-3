From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall improvements/suggestions/discussion
Date: Wed, 23 Feb 2022 19:56:42 +0000
Message-ID: <21974.c1049158415@nixpkgs.nixlore.dev>
In-Reply-To: <21974@nixpkgs.nixlore.dev>
References: <21974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21974#issuecomment-1049158415
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this got bigger than I had time for so I basically just dropped it. I haven't kept up with recent changes but I assume that many of the ideas are still relevant. I could try to split it up into individual issues but it might make more sense to just close this for now - unless someone else has time and motivation to work on a implementation.

> Suggestion: Use allowPing for both IPv4 and IPv6

That's a low-hanging fruit. I'd like that setting to also apply to IPv6 for consistency but I don't know how others feel about it. It's not a big deal in any case (and IMO there are very few (if any) reasons for setting it to `false` in the first place).

> Suggestion: Use -w (wait for the xtables lock) everywhere

The switch to `iptables-nftables-compat` may or may not fix that automatically (I haven't checked).

> Suggestion: Properly reset the firewall

This was my main motivation and would require a complete rewrite of the firewall module. Or rather an additional module as it doesn't work for every use-case. The idea was that the firewall rules would be configured completely declarative via the NixOS configurations and all changes would be applied with an atomic operation (i.e., it either works completely or the operation fails and everything will remain as it is - currently this isn't the case). This is easy to implement when configuring everything through NixOS but it doesn't work when using tools like Docker and LXD as they modify firewall rules by default (can be disabled but I doubt that many users do it manually). The "problem" is that any firewall changes made outside the NixOS configuration will be discarded when reloading the firewall rules.
(The nftables module might already use an atomic approach.)
Edit: Yes, from a quick look it seems to be an atomic operation:

https://github.com/NixOS/nixpkgs/blob/4c21b7bf132c572b2a4b906d1be2449518ad47d1/nixos/modules/services/networking/nftables.nix#L115-L126

https://wiki.nftables.org/wiki-nftables/index.php/Atomic_rule_replacement

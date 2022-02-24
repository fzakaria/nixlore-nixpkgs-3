From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall improvements/suggestions/discussion
Date: Thu, 24 Feb 2022 16:44:44 +0000
Message-ID: <21974.c1050048872@nixpkgs.nixlore.dev>
In-Reply-To: <21974@nixpkgs.nixlore.dev>
References: <21974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21974#issuecomment-1050048872
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Suggestion: Use -w (wait for the xtables lock) everywhere

Doesn't seem to be a problem anymore, according to https://www.redhat.com/en/blog/using-iptables-nft-hybrid-linux-firewall:

> In comparison to legacy iptables, iptables-nft has a few clear benefits: With back end transactions being atomic, there is no need for the global xtables lock which has proven problematic in environments with large and/or rapidly changing rulesets. 

---

> Suggestion: Use allowPing for both IPv4 and IPv6

I'd rather prefer renaming this to `allowPing4` to make the distinction clear. Blocking ICMP is bad in general, and even worse for IPv6. If people really want to block ping6 without breaking the rest of icmp, they should probably configure things explicitly, and what ICMP messages to drop.

---

> Suggestion: Properly reset the firewall / atomic replacement

I don't think it's feasible without a refactor of the firewall module (and probably switching to more nftables features). I'm also not sure declaratively managing *all* firewall rules exclusively will work - maybe we can do atomic replacements of individual "NixOS firewall" nf_tables. I propose we tackle https://github.com/NixOS/nixpkgs/issues/161428 first (which would further clarify `networking.nftables.rulesetFile` and then follow up on that. There's also already an issue on that, https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-1048295371.

From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Tue, 28 Jul 2020 17:14:57 +0000
Message-ID: <22586.c665165960@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#issuecomment-665165960
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I think specifying both full iptables rules as well as supporting CIDR-style fw rules should be supported.

I don't think the two PRs are in conflict as they are at two different abstraction levels.

However, regarding this PR, I think the abstraction presented is slightly too complex.  It should be to be able to represent a firewall for *incoming/outgoing connections to services* mostly.

I think the rules used on AWS is a reasonable abstraction, see https://aws.amazon.com/blogs/aws/new-descriptions-for-security-group-rules/

Thus:

- Separate inbound and outbound rules
- Inbound rules are what people will usually care about, so that simplifies documentation
- For inbound rules, don't allow specifying `sport`, it's very rarely needed.  Or as a minimum, use `port` to designate the local service port.
- Likewise for outbound rules, we only care about the local service port in this abstraction.  Thus no `dport` and `sport`,  only `port` is used.
- Don't specify ipv4 or ipv6.  This should be derived from the syntax for the host/cidr.

Anything more complex should use the mechanisms in issue #12940

From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Tue, 28 Jul 2020 17:22:09 +0000
Message-ID: <23181.c665169577@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-665169577
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current `networking.firewall.allowedTCPPorts` firewall should be extended to support something similar to the AWS security groups configuration, see https://aws.amazon.com/blogs/aws/new-descriptions-for-security-group-rules/

I think the rules used on AWS is a reasonable abstraction, 

Thus:

- Separate inbound and outbound rules.
- Don't support `sourcePort` and `destinationPort` concepts.  Only support `port` which refers to the local port for both inbound and outbound rules.
- Apply across all external interfaces.
- Don't specify ipv4 or ipv6.  This should be derived from the syntax for the host/cidr.

Anything more complex should use the mechanisms in issue #12940 or other mechanisms suggested in this thread.

However, restricting access to a service based on CIDR *should not* be "advanced" as it's supported in typical cloud environments today.

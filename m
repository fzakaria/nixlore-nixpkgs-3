From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebtables: restore legacy commands
Date: Sun, 15 Mar 2020 14:37:06 +0000
Message-ID: <81545.c599218499@nixpkgs.nixlore.dev>
In-Reply-To: <81545@nixpkgs.nixlore.dev>
References: <81545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81545#issuecomment-599218499
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a package depends on nftables and not ebtables, should it not just replace ebtables with nftables or vice versa?

It's more of `ebtables-nft` vs `ebtables-legacy` - they both have same CLI interface but use different kernel API under the hood.

> Is there a use-case for a package or system depending on both the new nftables commands and the old ebtables commands simultaneously, by both being present and named differently?

`nftables` and `ebtables` is just a frontends for kernel API's.
`nft` and `ebtables-nft` commands can be used at the same time but using different API's concurrently (`ebtables-legacy` and `iptables-nft` for example) is a bad idea.

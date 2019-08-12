From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "DNSSEC validation failed" when enabling resolved
Date: Mon, 12 Aug 2019 19:49:06 +0000
Message-ID: <66451.c520569089@nixpkgs.nixlore.dev>
In-Reply-To: <66451@nixpkgs.nixlore.dev>
References: <66451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66451#issuecomment-520569089
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter this on some networks but not others. In my case, the server is advertising it supports DNSSEC, but queries for the RR are returning empty DNSKEY entries (probably stripped out by some network-local DNS proxy).

In my case, the failure mode of resolved is correct but unusable because of a broken network configuration. `allow-downgrade` assumes that servers advertising DNSSEC don't break DNSSEC, otherwise there would be even less of a reason to use it.

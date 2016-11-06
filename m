From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: option to disable/loosen reverse path filtering
Date: Sun, 06 Nov 2016 09:55:16 +0000
Message-ID: <20204.c258668060@nixpkgs.nixlore.dev>
In-Reply-To: <20204@nixpkgs.nixlore.dev>
References: <20204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20204#issuecomment-258668060
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we're already doing reverse path filtering by default using the rpfilter iptables module if the firewall is enabled.

It's a bit weird weird to have the definition of `networking.forceReversePathFiltering` on the grsecurity module. Does grsecurity enable the rp_filter sysctl by default?

Furthermore, having two options in NixOS is very confusing. I would suggest to always disable the `rp_filter` by default (`mkDefault`) as it just filters IPv4 traffic. The netfilter module has much more configurations options and features due to the fact that it is an iptables module.

@joachifm What's your opinion on this?

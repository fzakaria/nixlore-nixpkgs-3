From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: option to disable/loosen reverse path filtering
Date: Sun, 06 Nov 2016 11:29:51 +0000
Message-ID: <20204.c258674956@nixpkgs.nixlore.dev>
In-Reply-To: <20204@nixpkgs.nixlore.dev>
References: <20204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20204#issuecomment-258674956
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah damn, I somehow missed them. I guess because I was looking at the sysctls, I didn't think to look at iptables :)

Since this is implemented in two places, the firewall settings should set the sysctl setting too, I think. Do you concur? If so, I'll close the PR and start a new one.

> Was the firewall disabled for your tests with cjdns?

No, it wasn't. I'm not entirely sure that the cjdns problem was due to reverse path filtering now; I made a bunch of changes to various things and it's working :) But I didn't change the firewall RP filter.

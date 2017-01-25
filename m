From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Disable conntrack helper autoloading by default
Date: Wed, 25 Jan 2017 01:24:56 +0000
Message-ID: <22034.c274992796@nixpkgs.nixlore.dev>
In-Reply-To: <22034@nixpkgs.nixlore.dev>
References: <22034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22034#issuecomment-274992796
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I did some testing and tweaking and came to the following conclusions:

  * `nf_conntrack` will get loaded automatically if it is required by an iptables rule. This happens when our firewall is enabled.
  * If the firewall is disabled, `autoLoadConntrackHelpers` won't be respected anyway, so `nf_conntrack` wasn't loaded before and will not be loaded after this PR.

To be sure `autoLoadConntrackHelpers` is even working if we should change our firewall logic, I've added code to add `nf_conntrack` to `boot.kernelModules` if `autoLoadConntrackHelpers` is enabled.

The tests are still green and we're good to go. :beers:

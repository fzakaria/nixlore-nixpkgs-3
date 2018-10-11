From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, nss: enable SSLKEYLOGFILE option
Date: Thu, 11 Oct 2018 13:28:53 +0000
Message-ID: <48204.c428955312@nixpkgs.nixlore.dev>
In-Reply-To: <48204@nixpkgs.nixlore.dev>
References: <48204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48204#issuecomment-428955312
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining.

I don't think we should enable this feature by default. It does increase the attack surface. I agree it's not a straightforward attack, but this might for instance be used by an attacker who has short-term access to your computer to intercept traffic later...

For debugging TLS connections  there are better options like installing a man-in-the middle proxy (like `mitmproxy`): it must only be installed when you really use it, plus it's generic and doesn't require modifying/rebuilding applications.

> I assumed that what was the case for Debian would also be the case for NixOS.

Not necessarily. Each distro makes their own tradeoffs. Arch, for instance, does not enable this.

That said, I'm fine with adding the option but not with enabling it for firefox by default. A user who really wants it should then override firefox locally.

> have another Firefox package (nixpkgs.firefoxSslKeyLog) that has this option enabled.

Definitely not. Since there are good alternatives for debugging, this feature isn't important enough to duplicate firefox.

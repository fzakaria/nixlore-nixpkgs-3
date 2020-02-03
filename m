From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS over TLS wiki setup not working
Date: Mon, 03 Feb 2020 12:15:08 +0000
Message-ID: <79102.c581386234@nixpkgs.nixlore.dev>
In-Reply-To: <79102@nixpkgs.nixlore.dev>
References: <79102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79102#issuecomment-581386234
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though one possible corner case: when port 853 is blocked, possibly in an airport wifi, there is no fallback resolver with the current wiki setup.
I think either:
1. dnsmasq-nm.conf needs to be amended to have external name server other than `127.0.0.1#5453`.
2. Set one of the upstream servers to use 443. This is suggested in the wiki, but not enforced. The default value of `services.stubby.upstreamServers` still uses 853 for everything.

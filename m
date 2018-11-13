From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DNS resolutions with NixOS + NetworkManager
Date: Tue, 13 Nov 2018 09:33:28 +0000
Message-ID: <50290.c438198396@nixpkgs.nixlore.dev>
In-Reply-To: <50290@nixpkgs.nixlore.dev>
References: <50290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50290#issuecomment-438198396
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `services.nscd.enable = false;` to make the browser behavior less surprising: browsers go through nscd which caches negative hits for a few minutes, while dig talks directly to DNS. (Related: #50042.) However, the root cause likely is a broken upstream DNS server that can respond with no-such-domain for real domains, and, as @domenkozar says, this can be fixed by overriding the DNS server in the NetworkManager settings.

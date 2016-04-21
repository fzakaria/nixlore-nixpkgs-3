From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Thu, 21 Apr 2016 17:13:07 +0000
Message-ID: <14874.c213022194@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-213022194
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I gathered some more info:
cache.nixos.org resolves to (among others) `server-54-240-184-235.ams50.r.cloudfront.net`

Now, try
`curl -H 'Host: cache.nixos.org' http://54.240.184.235/nix-cache-info`
a whole bunch of times in rapid succession, until an invocation takes multiple minutes to complete. (querying this server this rapidly is what nix does too, and it does eventually have downloads that take multiple minutes to complete).

I suspect cloudfront is doing throttling or firewalling.

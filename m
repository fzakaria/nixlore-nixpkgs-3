From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: allow routes to overlap with other routes
Date: Sat, 24 Aug 2019 06:02:01 +0000
Message-ID: <66689.c524523693@nixpkgs.nixlore.dev>
In-Reply-To: <66689@nixpkgs.nixlore.dev>
References: <66689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66689#issuecomment-524523693
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure there ever is one-size-fits-all solution to this. I think `replace` will probably break more configs than `add`. There's definitely something to be said for Wireguard keeping track of its own routes, but I think the best way to do this is to give it its own routing table, and then doing setup/teardown of the rules to pick table manually. I do something like this:

```
ip -4 rule add to all lookup 80 pref 40
ip -4 rule add to ${endpoint} lookup main pref 30    # Traffic to wireguard host
ip -4 rule add to 192.168.0.0/16 lookup main pref 30 # local /16
ip -4 rule add to all lookup 80 pref 40
```

where `80` is the routing table I picked for wireguard to use. This is obviously not perfect, because there's still manual decisions to be made (just for rules instead of routes) -- but on the other hand we completely avoid clobbering the main routing table under any circumstances.

A completely different approach is to have proper network namespacing, but that's a rather large overhaul.

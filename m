From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Sat, 18 Mar 2017 22:39:53 +0000
Message-ID: <23621.c287580152@nixpkgs.nixlore.dev>
In-Reply-To: <23621@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#issuecomment-287580152
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So IANA has edited _service-names-port-numbers.xml_ many times in the last few days, proving my initial assumption to be false.
I've looked at what @Mic92 proposed and while it is a good way to keep track of IANA revisions I feel this is somewhat overkill to rely on 200 python LOC and a TravisCI job for this. I'm inclined toward following KISS principles. Plus the XML parsing is done in a jiffy with `awk` scripts.

Moreover, we don't really need to keep a close track of what IANA changed. On many occasions, the update concerns people and organizations info, not the actual services numbers. We only need to have XML sources that are recent enough.

I just pushed a refactor where I copy the two XML here on the GH repo newt to `default.nix` and they are parsed directly with no fetching involved. This seems the most sensible way to handle this.

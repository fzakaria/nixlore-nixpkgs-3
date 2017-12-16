From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure: 1.8.0 -> 1.9.0.273, new tools!
Date: Sat, 16 Dec 2017 14:43:37 +0000
Message-ID: <32695.c352187674@nixpkgs.nixlore.dev>
In-Reply-To: <32695@nixpkgs.nixlore.dev>
References: <32695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32695#issuecomment-352187674
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's any more burdensome.  In both cases, if any dependency changes, you have to re-run the build outside of nix and capture a new blob of data about the new dependencies -- in your approach, a combined checksum, in mine an exploded-out list of checksums.  But either way you just drop in the new generated thing and move on.

If you have a bunch of maven builds, though, my approach lets you share all their shared dependencies in the nix store.

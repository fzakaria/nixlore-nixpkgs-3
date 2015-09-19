From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 0.12.7 -> 4.1.0
Date: Sat, 19 Sep 2015 18:31:47 +0000
Message-ID: <9941.c141696328@nixpkgs.nixlore.dev>
In-Reply-To: <9941@nixpkgs.nixlore.dev>
References: <9941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9941#issuecomment-141696328
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

io.js and node.js merged. Node.js 4.0.0 is really io.js 3.2.x with changes from Node.js wrapped into it. In effect, io.js swallowed node.js up, and donned its name. Seeing that the people working on io.js were the same people working on node.js before the split, it's more like io.js was a continuation of node.js as Joyent became an impediment for development. As such, Node 0.10.x feels really outdated.

@domenkozar There's no reason to keep the io.js package, given that the way I was updating it was to follow the latest version and not keep older versions. (I haven't been updating it recently because of a minor bit of apathy, but meh.) If this was io.js 4.1.0, it'd be replacing the current io.js version.

Re: Broken packages - Given different versions of V8 used, many npm packages that uses binary parts will not compile. Though as those packages update to `nan` 2+, that's being fixed. But that's a problem in every distribution, not real NixOS specific. Really, NixOS helps this because for the packages that aren't updated yet (or never will update), we can have them specifically rely on Node 0.10.0. But I'm not sure if any of those packages are currently in our registry.

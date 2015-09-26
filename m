From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Sat, 26 Sep 2015 01:02:28 +0000
Message-ID: <6208.c143387128@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-143387128
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington I'm not sure to understand, do you mean the `isIPv6` check used only in `forwardPorts` and not in, for example, `internalIPs`, `externalIP`?

I added `isIPv6` thanks to @edolstra's comment on Feb 9, but I didn't thought to use it to unify other options... I believe `internalIPs` could benefit from this unification too, because it's also a list of IPs, but options with a single IP like `externalIP`, `hostAddress` and `localAddress`, requiring a singe IP, can only have an IPv6 variant to allow both IPv4 and IPv6 usage.

@ts468 I'm a bit busy these days so I'd really appreciate you rebase this PR, I have no idea it if it's straightforward of if there's some adaptations to do... I gave you commit access to `valeriangalliat/nixpkgs` so you can update this very branch directly. Feel free to ask me if you have any question.

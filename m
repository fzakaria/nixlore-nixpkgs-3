From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS fails during nixos-install in Virtualbox
Date: Fri, 13 Feb 2015 13:46:45 +0000
Message-ID: <6066.c74255320@nixpkgs.nixlore.dev>
In-Reply-To: <6066@nixpkgs.nixlore.dev>
References: <6066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6066#issuecomment-74255320
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, after you forked the nixbox repo you didn't change anything that would impact DNS resolution, so there must be an issue with something in NixOS. Did you try building with 14.04 to confirm that it worked at some point?

I think the least-effort way forward is doing a bisection, trying to build various 14.04/14.11 versions until you find the set of changes that might be the problem.

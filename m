From: "jemilsson" <jemilsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix vlan interface bring up on boot
Date: Sat, 11 Aug 2018 09:59:43 +0000
Message-ID: <44347.c412264880@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347#issuecomment-412264880
X-GitHub-Login: jemilsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the proper networking terminology is "physical interface".

I am suffering from the issue this PR seems to be solving. I have a system that more often than not fails to boot because of the interfaces being brought up in the wrong order. Since the the networking scripts are already littered with similar hacks I have trouble seeing the issue with using the same pattern once more.

English isn't my first language either, but I tried to formulate a better comment below:

"We try to bring up the logical VLAN interface. If the physical interface the logical interface is dependent upon is not up yet we will fail to immediately bring up the logical interface. "|| true" is a hacky workaround for this issue, resulting in the logical interface being brought up later on."

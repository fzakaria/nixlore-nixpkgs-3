From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker + Kubernetes = no default bridge, commands fail
Date: Sun, 27 Dec 2020 10:47:52 +0000
Message-ID: <71040.c751452287@nixpkgs.nixlore.dev>
In-Reply-To: <71040@nixpkgs.nixlore.dev>
References: <71040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71040#issuecomment-751452287
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There you go - https://gist.github.com/mikroskeem/683926a55c5b65d9343b9397ccc09afa.

Here are few notes and warnings:
1) I copied the files from nixpkgs and made changes directly - pick last commit before 1 Jul 2020 and run `diff`; There might be some comments beginning with `zentria:`, search for them too.
2) Anything what touches networking/firewall probably bricks flannel. Solution: reboot.
3) You must reset your existing k8s setup - don't also forget `etcd` and so on. Do not bother draining the node.
4) Something in the networking part is broken, at some point 50% of the connections just time out (over a week of uptime or so - pretty much every Monday debugging/headache/dumpster fire/reboot cycle)

In conclusion: if something breaks, good old "have you tried turning it off and on again" practice applies.

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.8.2 -> 4.8.3
Date: Tue, 06 Mar 2018 23:00:27 +0000
Message-ID: <36388.c370960211@nixpkgs.nixlore.dev>
In-Reply-To: <36388@nixpkgs.nixlore.dev>
References: <36388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36388#issuecomment-370960211
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that `qemu-xen`'s `fetchgit` expression depends on branch/tag instead of revision hash and xen devs move it from time to time. If you look at the log you'll notice that I had to fix that at least once before.

I'm unsure whenever this is a feature or a bug. If we change that tag to revision hash it would become deterministic. But if we leave it as is, then I would notice that they patched `qemu-xen` with some new XSA on the next mass rebuild when updating a single machine I have that uses `qemu-xen` instead of the upstream qemu :)

Feel free to do either. If you leave it as is I'll switch it to revision hash after I subscribe to XSA's :)

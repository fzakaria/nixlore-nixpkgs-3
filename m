From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Mon, 02 Jun 2014 20:11:08 +0000
Message-ID: <2798.c44884808@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-44884808
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Combining: the reason is to reduce the amount of rebuilding and testing for relatively safe (but expensive) changes.
- Branch: I can use whatever branch you want. This was the only one that already had a Hydra jobset and suitable name, nothing more.
- Contents: it is only the two branches, gcc bump, and 4 fixup commits for failures. The rest was in master already, but github's way of showing it isn't very insightful. (Two of the "master" commits are also forgotten cherry-picked into the branch as well, which I overlooked and it doesn't help the view.) I can e.g. merge those atop master anew, if you prefer; derivation hashes will remain the same.

Maybe each of these mass-rebuild stabilizing attempts should have its own branch instance, I don't know. It can always happen that some big breakage occurs and noone will we able to fix it (soon), so it will have to be cancelled/split up. E.g. this time I tried (locally) for a bigger change, including #2117 as  well, but I run into problems without obvious cause/fix.

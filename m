From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does beesd actually work?
Date: Tue, 26 May 2020 16:51:43 +0000
Message-ID: <88955.c634146266@nixpkgs.nixlore.dev>
In-Reply-To: <88955@nixpkgs.nixlore.dev>
References: <88955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88955#issuecomment-634146266
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me -- I use it in practice. That said -- typically, if you're running a bunch of lxc containers, you'd want to directly mount a shared Nix store into all of their namespaces, so that shared store wouldn't be duplicated (and require deduplication) in the first place.

bees really stands out in scenarios where file-by-file deduplication isn't good enough -- if you _can_ do file-by-file, using `xfs_io dedupe` or even `cp --reflink=always` (caveat that using `cp` loses the guarantees that a `dedupe` operation will be nondestructive) is your friend.

Anyhow -- if you have a lot of content you know isn't being deduplicated, the first place I'd start is inspecting `/.beeshome/beesstats.txt`, and taking any remedial action implied (if the hash table is full, f/e, you know it needs to be larger); followed by reading through https://github.com/Zygo/bees/blob/master/docs/wrong.md, making sure you aren't doing something like `btrfs defrag` that undoes bees' work (or leaving autodefrag turned on), etc.

The second place I'd start is talking to upstream.

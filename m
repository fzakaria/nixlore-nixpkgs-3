From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: reserve some uids/gids
Date: Sun, 06 Apr 2014 04:53:09 +0000
Message-ID: <2109.c39658558@nixpkgs.nixlore.dev>
In-Reply-To: <2109@nixpkgs.nixlore.dev>
References: <2109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2109#issuecomment-39658558
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I asked @edolstra the other day about this, and he said reserving UIDs in this case is fine. In my case, the software is (mostly) publicly available, just with a non-free license, and the packages/modules will be available in my nixpkgs branch as right now, unfree modules are (mostly) unwelcome. Hence having UIDs/GIDs upstream greatly simplifies keeping the branches rebased (otherwise, merges get complex as IDs change, and then permissions get botched on `nixos-rebuild` later because permissions change, too).

But I don't know what to do in the more general, this-service-is-really-proprietary-but-I-need-an-ID case. Hashing is one option. Another is to actually reserve a part of the ID space for non-upstream needs (say all UIDs/GIDs in the range [2^15, 2^16] and provide a slightly different API for mapping private ids to this ID space.)

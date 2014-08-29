From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stdenv depcheck
Date: Fri, 29 Aug 2014 10:02:57 +0000
Message-ID: <3783.c53858070@nixpkgs.nixlore.dev>
In-Reply-To: <3783@nixpkgs.nixlore.dev>
References: <3783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3783#issuecomment-53858070
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree with you on several points:
- the current pull request is a bit verbose and ugly,
- it's not needed to know that findutils depends on glibc and coreutils,
- the description of stdenv recursive dependencies should be added to the final stdenv only, not all over the place,
- we don't need this kind of very careful dependency handling for the general, normal, every-day nix package (and you're right, Nix is really great in that!).

But I don't agree with the sentiment that we only have to defend against bootstrap-tools.  By doing small, easy, unnoticeable mistakes this staging stdenvLinux logic can be messed up.  I found more than one "catches" in the last month while I worked on this.

This is why I implemented the allowedRequisites, because that way we can describe this pull request with a lot less code.

Let me change this commit to be using the new nix feature and let's see how much kludge it adds in exchange of the extra safety for defending not just against bootstrapTools, but against double libcs, zlibs, binutils or whatever that can possibly happen.

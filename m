From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 17:48:09 +0000
Message-ID: <25304.c298385426@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298385426
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll just turn it off by default for now, since I think I missed some broken `meta` in many of the python packages which don't get evaluated by Hydra. I still want to turn it on by default, but can get more community input or make an RFC or something like that if you think this is too impactful.

@edolstra where are you leaning? Did my "unstructured random data in `meta` is useless" point make sense? Do you think the performance issues are actually a big deal?

Trying to gauge how controversial this is, basically, to decide whether an RFC is worthwhile.

To be clear, this is what I'm proposing:

1. Meta is for "semi-structured" data pertaining to packages. If you want to add a new flag that is likely to affect many packages, you should probably get community feedback and submit a PR adding it to the `stdenv/generic` schema.
2. If you want freeform data, leave it in a comment or a README adjacent to the package expression file
3. Check the `meta` schema _by default_ for _developers_. I don't know how to separate developers  at evaluation time from users and automated builds right now, but if we can do that, I'd like that.
4. Make sure the `meta` attrset is correct in all existing packages (mostly done, except that I seem to have missed a few).

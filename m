From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Mon, 01 Jul 2019 20:58:23 +0000
Message-ID: <63553.r256558620@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#pullrequestreview-256558620
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@rhendric  kool!

A few thoughts:
- this works awkward with default values - if option has some _default_, mkUnset will remove it (but restoring default value isn't that hard, as we can query `options`)
- attrs inside lists are impossible to unset. (those are also impossible to `mkForce`, so no big deal)

But this definitely has it's uses.

Reviewed-by: danbst <danbst@users.noreply.github.com>

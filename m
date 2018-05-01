From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Remove uses of libOnly
Date: Tue, 01 May 2018 14:23:09 +0000
Message-ID: <39683.c385682730@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385682730
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, thinking some more about this, I'm now unsure removing all of `libOnly` is a good idea anyway. I agree it shouldn't be overused, but `libOnly` is useful, not only for bootstrapping.

E.g. in case of `pulseaudio` and `jack`, those are pretty big pieces of software, but their libraries are pretty small, so, until we build against `libcardiacarrest` and (yet non-existent) `libemptynest` (or whatever) by default, having `libOnly` makes sense. It shouldn't be set by default, when possible, for hydra builds, I agree, but it would be nice to keep the option for independent builders (like me) that could then override things they don't need binaries for with `libOnly`.

(Actually, now what I think about it, it would be cool to have a maintained library of standard override profiles, like "everything minimal", "everything full", "suckless only", etc.)

What I think is totally reasonable part of motivation behind this PR is a homogeneous derivations for both values of `libOnly`. I.e. enabling `libOnly` should only produce `lib` (and `dev`, etc) outputs, and disabling would produce all of them.

In short: I think we should keep `libOnly`, but set it to `false` by default, and make derivation outputs homogeneous.

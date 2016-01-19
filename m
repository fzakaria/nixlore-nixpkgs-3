From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 15:48:01 +0000
Message-ID: <12474.c172893810@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172893810
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar the question is about what is the basic assumed "API" of NixOS? We expect to have a working Nix installation, plus two impurities, /bin/sh and /usr/bin/env. Now the question is what do we assume about the two impurities? Is /bin/sh expected to be bash or is anything compatible with sh enough? Is /usr/bin/env expected to be coreutils env or will any env work?

If we explicitly want to commit to a gnu coreutils-compatible /usr/bin/env, we should say so somewhere, but I think that's mostly incidental. At the same time, with no official policy, people might start assuming that and do fancier things in their shebangs. Having said that, I have never seen anyone do anything nontrivial with /usr/bin/env, so that's why I think @nathan7's proposal is almost certainly fine, and a meaningful improvement to a use case I have as well.

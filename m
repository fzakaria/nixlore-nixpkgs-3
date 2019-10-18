From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "perl-modules: do not create perllocal.pod, for determinism"
Date: Fri, 18 Oct 2019 17:48:30 +0000
Message-ID: <70317.c543858617@nixpkgs.nixlore.dev>
In-Reply-To: <70317@nixpkgs.nixlore.dev>
References: <70317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70317#issuecomment-543858617
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a few failures on staging-next (#71221) from this, where adding `installTargets = "pure_install";` fixes the build, eg. [XMLSAXExpat](https://hydra.nixos.org/build/103393434). Doesn't look like there's that many failures, so probably OK to fix them separately: https://hydra.nixos.org/eval/1549399?filter=perl&compare=1549400&full=#tabs-now-fail

I don't have any insight into the perl stuff either, so not sure if there's a better way to fix the few failures than just adding `installTargets`. Just came across this when I saw a bunch of gnome3 stuff failing due to XMLSAXExpat.

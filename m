From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Sun, 31 Mar 2019 22:48:20 +0000
Message-ID: <51842.c478392799@nixpkgs.nixlore.dev>
In-Reply-To: <51842@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-478392799
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a very long git bisect session, I found that this commit, more specifically the `--destdir $GEM_HOME`  is responsible for breaking `bundlerEnv` in cases where the ruby (minor) version is not the latest one. I tested it with https://git.immae.eu/?p=perso/Immae/Config/Nix.git;a=tree;f=nixops/modules/websites/tools/diaspora;hb=61199e9367515ec28f2a24903ea12a7b6747c9c0 , but all my bundler applications in a similar situation (not the latest ruby version) broke at once after an upgrade, and reverting the destdir addition makes them work again ( https://git.immae.eu/?p=perso/Immae/Config/Nix.git;a=commitdiff;h=3345e58db4e8364a9561dc3d488da2438aca982a ).

The error only happens at runtime (in the systemd service, defined in default.nix in my example), while similar commands at build time (for instance `railsRoot` in diaspora.nix) work correctly. I tried multiple options and flags in vain, but I may have missed the "right" way to use `bundlerEnv` that would make it work...

Before reporting it as a regression issue, I’d appreciate a confirmation that it is actually a regression and not just me misusing  `bundlerEnv`.

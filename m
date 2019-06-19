From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix electron crash when using file chooser dialog
Date: Wed, 19 Jun 2019 08:52:21 +0000
Message-ID: <55057.c503470048@nixpkgs.nixlore.dev>
In-Reply-To: <55057@nixpkgs.nixlore.dev>
References: <55057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55057#issuecomment-503470048
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -Are all of them mandatory? I only have nixos on my machines running - no osx around..

They serve mainly to let reviewers know what you already did and that you are familiar with the contributing guidelines. Like many things around Nix, the individual checkboxes are left for PR authors to decide if they need them.


> Tested using sandboxing (nix.useSandbox on NixOS, or option sandbox in nix.conf on non-NixOS)

This should be done almost every time always every time, since without it, author cannot know if the change works. Sandboxing is also important to rule out accidental impurities that would break build for other people (most importantly, Hydra builds with sandboxing enabled).

> Built on platform(s)

This ties in to the first check mark. It is mostly to let the reviewers know where, you are certain, the change works. The more platforms are verified the better but we do not require user to check platforms they do not have access to.

> Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)

Here the applicability is described directly.

> Tested compilation of all pkgs that depend on this change using nix-shell -p nox --run "nox-review wip"

This would be very nice to have but the command is often very resource intensive, therefore some people are unable to run it. For that reason, we do not mandate it. Also not that [nox](https://github.com/madjar/nox) is somewhat abandoned and many people use [nix-review](https://github.com/Mic92/nix-review) instead.

> Tested execution of all binary files (usually in ./result/bin/)

This is also a good idea to make sure everything works as expected. If you are very certain your change does not affect the binaries, then you can skip it. For libraries, I usually just verify that the apps that use them still link and at least one of them can be run. Generally, if you update an application nothing depends on, checking if it starts is probably enough; for widely used libraries (e.g. GTK) you should be more diligent.

> Determined the impact on package closure size (by running nix path-info -S before and after)

This one would be nice to have for any update but I only ever bother when I change the set of dependencies. There might be a size creep in a release without dependency changes but that is probably extremely rare.

> Assured whether relevant documentation is up to date

This is very important but discovering all relevant docs can be hard. You should try `grep`ing Nixpkgs for relevant keywords. Hopefully, the maintainers will let you know if you miss something.

> Fits CONTRIBUTING.md.

This is probably the only hard requirement. You can decide to ignore some points from there if you have a **good** reason, but that is better left for experienced maintainers.

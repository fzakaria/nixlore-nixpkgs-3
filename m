From: "Minoru" <Minoru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paratype-pt-sane: s/sane/sans/
Date: Sun, 22 Jan 2017 17:26:04 +0000
Message-ID: <22029.c274344769@nixpkgs.nixlore.dev>
In-Reply-To: <22029@nixpkgs.nixlore.dev>
References: <22029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22029#issuecomment-274344769
X-GitHub-Login: Minoru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checklist seem to be geared towards people who know what they're doing locally and need only a couple of pointers to figure out what Nixpkgs maintainers need to consider the changes tested. Me being a drive-by contributor with zero experience in writing my own derivations or anything, plus not much time right now to dive into all this stuff (notice the commit date is a week ago?), it presented an insurmountable challenge. The most specific question I can come up with is: where can I find the more extensive documentation on contributing? Not just a list of things I can do with Nix—i.e. not the Nix manual—but specific steps of how I build and test my changes before submitting a PR.

If you're interested what I ran into specifically, here goes.

I've set `nix.useSandbox = true` in my `/etc/nixos/configuration.nix`, ran `nixos-rebuild switch`, and… then what? I *assumed* I should try `nix-build`; I ran `nix-build sans.nix` in `pkgs/data/fonts/paratype-pt`, but it gave me an error: "cannot auto-call a function that has an argument without a default value (‘stdenv’)". I skimmed the synopsis in the man page, didn't see a clear way forward, and gave up.

`nix-shell -p nox --run 'nox-review wip'` said it "must be run in a nix repository". But isn't `pkgs/data/fonts/paratype-pt` a "nix repository"? Again, I gave up.

The third item is the only one I knew what to do about. Fonts don't contain executables :)

Regarding the fourth item: it seems that the box should be ticked by a person who reviews the PR, but then it's not clear why it's even in the checklist.

From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.5.0 -> 1.7.0
Date: Sun, 07 Jan 2018 17:27:10 +0000
Message-ID: <33532.c355838143@nixpkgs.nixlore.dev>
In-Reply-To: <33532@nixpkgs.nixlore.dev>
References: <33532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33532#issuecomment-355838143
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it feasible that the test suite is indeterministic somehow? See e.g., #32762 (review) where the build does pass.

I don't think so. I built it multiple times on my machines and had no problems.
Usually I build on three machines to test. Fedora, NixOS and Mac OSX
This time I skipped the NixOS build because I was quite sure that it is sufficient to test on Fedora only.
If you look at https://github.com/NixOS/nixpkgs/pull/33483#pullrequestreview-87048581 you see that the bot build wasn't successful on Darwin too but since it is merged the hydra build was successful. (https://hydra.nixos.org/job/nixpkgs/trunk/dmd.x86_64-darwin)
For me it seems the bot has some issues on Darwin.

> Also, I see you indicate that you're not using sandboxing for testing, how do you eliminate the possibility of implicit dependencies & in general ensure reproducibility across systems?

At the moment NixOS is my only system with sandboxing enabled. Normally I would enable it everywhere but needed to disable it on the other systems because of some issues.
AFAIR on Darwin it is currently not supported. Don't remember the issue for Fedora at the moment.

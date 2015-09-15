From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages multiprocessing: remove package
Date: Tue, 15 Sep 2015 12:52:32 +0000
Message-ID: <9873.c140378827@nixpkgs.nixlore.dev>
In-Reply-To: <9873@nixpkgs.nixlore.dev>
References: <9873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9873#issuecomment-140378827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multiprocessing is only needed for Python 2.4 and Python 2.5. Both are
unavailable in nixpkgs, thus there is no reason to have this package in
nixpkgs. Anyway, because the package didn't specify whether it should be
disabled for certain Python versions, it was built on all versions. Because
differences between Python 2 and 3, the Python 3 derivations failed.

The link below shows the failing derivations for master, filtered on
multiprocessing keyword. I regularly check Hydra for failing Python
packages, so that's why I noticed.
http://hydra.nixos.org/eval/1221294?filter=multiprocessing&compare=1221225&full=#tabs-still-fail

I recommend this gets merged first so Hydra won't fail anymore, and then
you can alter your PR based on these changes. A rebase and removing the
patchPhase, should be sufficient.

On Tue, Sep 15, 2015 at 2:45 PM, Guillaume Maudoux <notifications@github.com

> wrote:
>
> @FRidh https://github.com/FRidh My pull request solves a timing problem
> that makes the test fail on slow machines.
> I never saw any problem on hydra regarding the multiprocessing package.
>
> Can you show me how you detected a problem with it ?
> I am not yet comfortable with hydra.
>
> If you do not mind, I will update my pull request to include the fix for
> the multiprocessing package.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9873#issuecomment-140375983.

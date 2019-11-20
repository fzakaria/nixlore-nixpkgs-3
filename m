From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (discussion) gnunet package: uncontrolled patching of localhost to 127.0.0.1 has sideeffects
Date: Wed, 20 Nov 2019 11:34:31 +0000
Message-ID: <73793.c555965077@nixpkgs.nixlore.dev>
In-Reply-To: <73793@nixpkgs.nixlore.dev>
References: <73793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73793#issuecomment-555965077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the checking code sounds inconvenient to discover actual errors. What we have right now obviously needs better discovering which tests can work in your environment.
Building gnunet from git on Hydra is no option I guess, and I think I can't ask you to create a "flavor" of the package which runs the tests so that we can see somewhere which tests fail and why?

> It would be nice if gnunet provided test suite that we could install and run in a VM, something like https://wiki.gnome.org/Initiatives/GnomeGoals/InstalledTests that many Freedesktop projects offer. We even support multi VM tests (e.g. 

My idea earlier this year after joining NetBSD and reading up on its testsuite, was to implement Kyua-based tests, which however would be additional material. If we switch away from the mixture of tests we have right now is another subject.

> Alternately, make check could allow skipping tests that require features that are not available in our chroot.

As far as I am aware this already happens, tests which can not run get skipped. But we might have some more work with identifying what to skip when. I don't run NixOS on my test machines, but I am aware of one person in our team who (used to?) work with NixOS.

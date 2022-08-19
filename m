From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add installed tests
Date: Fri, 19 Aug 2022 22:33:51 +0000
Message-ID: <34987.c1221139190@nixpkgs.nixlore.dev>
In-Reply-To: <34987@nixpkgs.nixlore.dev>
References: <34987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34987#issuecomment-1221139190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willbush Sorry, this got lost in the noise.

> I noticed that graphene and json-glib tests execute very fast. I was wondering why a VM has to be spun up for them? Is it because we don't know how they modify their environment?

I think for installed tests it is desirable to make them closer to a real runtime environment.

> I noticed that gtksourceview5 runs [meson test](https://github.com/NixOS/nixpkgs/blob/7b9be38c7250b22d829ab6effdee90d5e40c6e5c/pkgs/development/libraries/gtksourceview/5.x.nix#L85) in the checkPase. Would installed tests still be desired?

Looks like the installed tests of gtksourceview5 run the [same set of tests](https://gitlab.gnome.org/GNOME/gtksourceview/-/blob/be7f40887e78063b2f7e9c7df54d3786990d2367/testsuite/meson.build#L68-88) as the test suite so installing them is probably not necessary.

I would say that the installed tests mainly make sense for tests that require realistic runtime environment or ones that take long time. If the test suite is mostly self-contained, running it in the build is sufficient.

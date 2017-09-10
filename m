From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.1.2 -> 2.1.3
Date: Sun, 10 Sep 2017 10:02:41 +0000
Message-ID: <29179.c328332395@nixpkgs.nixlore.dev>
In-Reply-To: <29179@nixpkgs.nixlore.dev>
References: <29179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29179#issuecomment-328332395
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One solution would be throwing out the first four lines in `preConfigure` which will cause `audacity` to use the bundled `ffmpeg` etc. I'm not sure if that's a nice solution, but it's a solution.

Right now I'm trying the build where I run `autoreconf` in `preConfigure` like arch does: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/audacity

This seems to make audacity use the system libraries. You need to add `autoconf automake libtool` to `buildInputs` for this to work.

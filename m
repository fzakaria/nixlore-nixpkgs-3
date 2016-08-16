From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: cleanups & improvements to run on non-NixOS systems
Date: Tue, 16 Aug 2016 10:43:27 +0000
Message-ID: <17768.c240067847@nixpkgs.nixlore.dev>
In-Reply-To: <17768@nixpkgs.nixlore.dev>
References: <17768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17768#issuecomment-240067847
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would you need `--closure`? Wouldn't building in the chroot work?

@edolstra, if you have a single-user installation and have not created the `nixbld` group, building in the chroot doesn't work as you are root and nix-build doesn't know which user to use to lose privileges.

I suppose it would work when creating the `nixbld` group and a build user.

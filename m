From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic/setup.sh: More robust unpacking
Date: Sun, 23 Dec 2018 13:59:40 +0000
Message-ID: <50961.c449638192@nixpkgs.nixlore.dev>
In-Reply-To: <50961@nixpkgs.nixlore.dev>
References: <50961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50961#issuecomment-449638192
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woehr It appears that the `--delay-directory-restore` option exists there because that mode should *not* be the default. Yet this PR makes it enabled by default and unconditionally. Even if it fixes your issue, it will invite breakage for someone else (perhaps somebody working with large tarballs). I don't think anybody wants that. So have you considered options that don't require modifying stdenv? In your derivation you could set `TAR_OPTIONS = "--delay-directory-restore";`. If that doesn't work, one could always make a derivation to wrap around `fetchurl` to implement a custom tar unpacker or have this logic put in overridden `unpackPhase` of your derivation.

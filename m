From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Tue, 02 Feb 2021 00:13:47 +0000
Message-ID: <79303.c771250190@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-771250190
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am actually completely with @edolstra on this subject. I just spent half a day trying to build sqlite DSO's with `-fsanitize=address` and `-shared-libasan`. The latter is silently dropped by `libtool` when linking. And I have absolutely no clue why. Probably some globbing or `sed` issue in the 12556 lines bash madness this build system consist of. Thanks to the power of `NIX_CFLAGS_COMPILE` and especially `NIX_LDFLAGS` this was rather easy to resolve.

Don't get me wrong. Using the capabilities of the build system first is a good thing. And I am all-in for removing `NIX_CFLAGS_COMPILE` and `NIX_LDFLAGS` whenever possible. But sometimes we just need a sledgehammer to make an uncooperative build system obey.

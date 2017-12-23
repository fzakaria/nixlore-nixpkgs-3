From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: doc: implement related packages in the manual"
Date: Sat, 23 Dec 2017 15:24:34 +0000
Message-ID: <33006.c353731753@nixpkgs.nixlore.dev>
In-Reply-To: <33006@nixpkgs.nixlore.dev>
References: <33006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33006#issuecomment-353731753
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the culprit for this error on master is
08b8bc24cb818d78971f6cb941b7991e54c6971b. Reverting it and applying my
original changes from `nixos/related-packages` branch makes everything
work as expected.

The thing is, of course, that its not
08b8bc24cb818d78971f6cb941b7991e54c6971b that is the wrong here, nor are
my patches, the problem is that 08b8bc24cb818d78971f6cb941b7991e54c6971b
makes `-A manual` evaluate manual for `aarch64-linux` and that fails
because accessing `${package.name}` and `${package.meta}` on a platform
unsupported by a given package fails. I think the latter is a bug
somewhere in `stdenv.mkDerivation`/`check-meta.nix` or related which
ought to be fixed by someone who knows how those things work in detail.
I'm feeling fairly incompetent looking at that code.

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apulse: 0.1.10 -> 0.1.11, add pressureaudio
Date: Sat, 17 Feb 2018 17:58:16 +0000
Message-ID: <35076.c366459253@nixpkgs.nixlore.dev>
In-Reply-To: <35076@nixpkgs.nixlore.dev>
References: <35076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35076#issuecomment-366459253
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either use `:` for empty phases and reduce verbosity here, or fix the typo: ‘‘Coping’’ → ‘‘Copying’’

Oops, that and the correct .pc files were lost in the git stash. Fixed. Thanks.

> Any reason for `cp -a` instead of `ln -s`?

I tried, but it gets ugly fast as the original has symlinks you have to
preserve too. It's gonna be rehardlinked by nix-store store optimization
anyway. (Header files too, btw.)

> Maybe remove this paragraph (and the last one)? As it is, `libpulseaudio` packages in Nix does not build any executables, and I am not sure there are any risks in failed attempts to connect by PA client library.

Fixed.

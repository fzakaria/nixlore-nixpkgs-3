From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sun, 15 Jul 2018 21:16:50 +0000
Message-ID: <36842.c405119052@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-405119052
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Also, where it should live? I dunno, build-support?
>I think `tests` makes sense. But `build-support` is fine too. Thats just details.

Well, /tests might have bad luck, especially as it doesn't test anything.

>We could just as well implement that with python. Although for passing arguments to command line tools and checking their exit code, python is probably more clumsy than bash. It'd work though.

I think we need to implement _some_ customisation from the beginning (so my question is which options and how we want to customise).

Implementation options are bash, python and generating trivial bash by nontrivial Nix. Pythong might be better for handling per-executable policies, but it is an extra dependency and yes it might be a bit more verbose for simple option passing.

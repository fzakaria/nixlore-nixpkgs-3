From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Wed, 15 Apr 2020 19:15:05 +0000
Message-ID: <85103.c614229062@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614229062
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both issues remain with NIX_PYTHONPATH.

The issue is that we say (in this PR) that a certain env variable should be exported. What is actually needed is declaring it provides a Python package and use that info. And that is something we already do...

> As far as I know, the reasons to avoid PYTHONPATH are

Also. The issue is that users should be able to use `PYTHONPATH` themselves, and certain namespace packages don't work well with it at all.

> I suppose you suggest we should use NIX_PYTHONPATH? It should be fairly easy to switch to it. I just never really got to the bottom of this ever since I started exploring Nixpkgs' Python wrapping system.

There is more to it.

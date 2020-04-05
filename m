From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New package WIP: upwork
Date: Sun, 05 Apr 2020 13:45:48 +0000
Message-ID: <30654.c609419220@nixpkgs.nixlore.dev>
In-Reply-To: <30654@nixpkgs.nixlore.dev>
References: <30654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30654#issuecomment-609419220
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if anybody uses upwork, but I generally find that it's easier to maintain things as part of upstream nixpkgs as opposed to having it live outside in separate patches or an overlay.

 From a cursory glance at your overlay, it's pretty close to being mergeable, so I'll strongly advise you to open a PR (with yourself as the maintainer please).

Two comments:
- you can use autopatchelfhook instead of the manual patchelf invocation.
- dpkg should go into nativeBuildInputs

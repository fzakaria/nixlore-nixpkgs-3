From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove cruft from platform descriptions
Date: Wed, 07 Feb 2018 12:35:18 +0000
Message-ID: <34274.c363755672@nixpkgs.nixlore.dev>
In-Reply-To: <34274@nixpkgs.nixlore.dev>
References: <34274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34274#issuecomment-363755672
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've started using just the "config" in my cross specifications and so far so good!

I don't cross-build kernels as part of my work or testing, and I note that is the remaining TODO item :).  Just wanted to chime in that the rest is in a good place!

Minor convenience thing: it's annoying to specify `--arg crossSystem '{ config = "x"; }'` instead of something like `--argstr crossConfig x`, especially as the good work on this issue makes anything other than config unnecessary (at least usually).  Is there a simple way we could allow the shorter syntax without compromising abstractions?
(similar to how we handle "system" today, minus special nix support)

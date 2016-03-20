From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: support Darwin & install docs/manpages
Date: Sun, 20 Mar 2016 21:42:12 +0000
Message-ID: <14005.c199033443@nixpkgs.nixlore.dev>
In-Reply-To: <14005@nixpkgs.nixlore.dev>
References: <14005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14005#issuecomment-199033443
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any references to `libav_9` anywhere, so that should be safe to drop. A couple packages still depend on `libav_0_8` specifically, though (keyfinder and oraclejdk/jdk-linux-base). 

Looks like the `install-doc` target is missing in older versions, but `install-man` is still there. I was more interested in at least getting the manpages installing, so I can just drop `install-doc` for now. I'll push a new commit and see if that passes.

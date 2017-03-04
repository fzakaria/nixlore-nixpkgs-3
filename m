From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: mesa bleeding edge
Date: Sat, 04 Mar 2017 20:29:17 +0000
Message-ID: <20454.c284178620@nixpkgs.nixlore.dev>
In-Reply-To: <20454@nixpkgs.nixlore.dev>
References: <20454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20454#issuecomment-284178620
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I wouldn't worry about it too much for 17.03.  I'd like it to be as easy as possible for people to run with bleeding edge mesa/llvm (for AAA games, etc), but that shouldn't impact the stable release.

It looks like there are tons of changes going in recently for amdgpu on llvm (https://github.com/llvm-mirror/llvm/commits/master/lib/Target/AMDGPU).  Any one of them could make a big performance difference for a recently released game, or enable support of a new device (e.g. Vega).

I still think it's best to just better abstract llvm so that it can easily build from svn with user config, but I haven't had any time to work on it.

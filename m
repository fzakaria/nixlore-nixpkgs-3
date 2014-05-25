From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: support for OS X
Date: Sun, 25 May 2014 12:58:11 +0000
Message-ID: <2636.c44132589@nixpkgs.nixlore.dev>
In-Reply-To: <2636@nixpkgs.nixlore.dev>
References: <2636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2636#issuecomment-44132589
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem with that would be how to handle offline builds. How would we 'sync' hydra's platform information back into nixpkgs? And what about spurious build failures? What would happen if hydra got commit access and pushed meta.platforms changes all over...?

I think a human is needed to decide whether a build failure is due to the platform (unfixable) or not (fixable).

But it is of course possible to set platforms to 'all', look at hydra's result and then update platforms.

From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 14:41:09 +0000
Message-ID: <9667.c137960810@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667#issuecomment-137960810
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, have to guess a bit here since I am not yet so deep into the stdenv things, just wondering if I understand things correctly: Only `stage3` adds `findutils` via the import of `common-path.nix`, if that's the case, then the change is only needed for the stages before `stage3` and I should move the environment variable from `preHook` into `stage1.preHook` and we should be safe for future updates of findutils.

I am going to try this out locally, need a hint though if I am on the right path and should try to update the PR accordingly after I got it working on my box.

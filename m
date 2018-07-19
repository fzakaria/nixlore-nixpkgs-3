From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Thu, 19 Jul 2018 00:16:55 +0000
Message-ID: <43559.c406113490@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-406113490
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came here to report that the removal of `/lib` patches in this PR fix the `Argument list too long` issue I am running into (note: on Linux!): https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405782328

I'm happy to have a workaround now, so thanks @angerman, this came just in time.

I agree with what @peti says. In the long run, we should make sure that all native libs are provided using `--extra-{include,lib}-dirs` so that Cabal knows about them, and putting Haskell libs there doesn't make much sense. Magic discovery at the last step through the linker wrapper is weird and hard to debug.

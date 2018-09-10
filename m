From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable parallel building
Date: Mon, 10 Sep 2018 21:29:56 +0000
Message-ID: <46406.c420067809@nixpkgs.nixlore.dev>
In-Reply-To: <46406@nixpkgs.nixlore.dev>
References: <46406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46406#issuecomment-420067809
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dealing with intermittent failures that have a large dependency tree like rustc is a pain in hydra. There are still thinks like [literal sleeps](https://github.com/rust-lang/rust/search?l=Makefile&q=sleep) in the rust makefiles, I'm almost certain we're going to revert this anyway. So this seems a bit pointless to me, even tho I'd like to have it enabled, since there's no indication that the problems might be resolved.

I suspect lower the io bandwidth in combination with concurrent builds are triggering problems that can't be reproduced on a machine with SSD or something similar like that.

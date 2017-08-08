From: "tmcdonell" <tmcdonell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix accelerate, updating to git versions
Date: Tue, 08 Aug 2017 03:50:56 +0000
Message-ID: <27617.c320842791@nixpkgs.nixlore.dev>
In-Reply-To: <27617@nixpkgs.nixlore.dev>
References: <27617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27617#issuecomment-320842791
X-GitHub-Login: tmcdonell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is because the versions of `accelerate-llvm*` don't build against `llvm-hs >= 4.0`. I was planning to make a new release of accelerate and friends soon to address this (just a couple bugs remaining). Note that git HEAD currently constitutes a major version bump, so if this goes ahead I'd suggest versioning this as 1.1.0.0-rc1 or similar, if you can.

I expect you'll need to also update `accelerate-examples` if you are pulling the git versions, but `accelerate-io-1.0.0.0` is probably okay.

What is the issue with the `cuda` package? Can this be fixed there, or is this just something specific to nix configuration?

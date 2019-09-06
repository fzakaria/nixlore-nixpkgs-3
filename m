From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: 3.0.0 -> 3.0.1
Date: Fri, 06 Sep 2019 15:00:21 +0000
Message-ID: <67975.c528889640@nixpkgs.nixlore.dev>
In-Reply-To: <67975@nixpkgs.nixlore.dev>
References: <67975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67975#issuecomment-528889640
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Pinning nixpkgs in the shebang line actually did help. I previously changed `NIX_PATH`, but apparently I messed something up or it doesn't propagate to nix-shell invocations. Weird.

Anyway, cryptpad 3.0.1 builds and runs now. What I still don't understand is that generate.sh (also with the now correctly pinned nixpkgs)  updates the global node-env.nix. See here: https://github.com/blitz/nixpkgs/commit/d107b45ca7769a4a93c4dd5f59f8ca77b99020e1 I've ignored these changes and it seems to be fine, but I guess this isn't intentional.

And thanks for the handholding here. Much appreciated!

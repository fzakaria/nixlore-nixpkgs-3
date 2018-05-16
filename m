From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape fails on nixpkgs-unstable
Date: Wed, 16 May 2018 20:37:43 +0000
Message-ID: <40586.c389657362@nixpkgs.nixlore.dev>
In-Reply-To: <40586@nixpkgs.nixlore.dev>
References: <40586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40586#issuecomment-389657362
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, tried to actually build the «bad» commit and it  looks like a non-deterministic failure that just happened to get triggered when the graphite2 change caused a rebuild.

Tried to reproduce the failure locally a bunch of times without success (using `--cores 4`). Might be enough to just re-run the inkscape job manually until  #40139 hits master?

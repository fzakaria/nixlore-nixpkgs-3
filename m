From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] editline: 1.16.1 -> 1.17.0
Date: Tue, 14 Jan 2020 23:12:34 +0000
Message-ID: <77050.c574417830@nixpkgs.nixlore.dev>
In-Reply-To: <77050@nixpkgs.nixlore.dev>
References: <77050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77050#issuecomment-574417830
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multi-line changes seem to include at least the following:

* run nix repl
* input something too long for your line, so it wraps to next (adjusting terminal size makes this easier ;))
* try jumping to start/end using control+A or control+E

The cursor jumps across lines now, instead of kinda redrawing in-place somewhat messily (try it with a version of nix before this update to compare :)).

I think we'll want to grab this patch while pulling this in: 2d2f3dabac63f30b8bd1862f5f88cb4efffde757 .

Not adding to PR myself since not entirely confident I understand what this fixes.
Maybe it can wat-- I forget that editline is "cheap" to patch here, compared to libedit which rebuilds all the things :).

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 4.3.2 -> 5.0.1
Date: Sat, 04 May 2019 01:13:16 +0000
Message-ID: <60744.c489281071@nixpkgs.nixlore.dev>
In-Reply-To: <60744@nixpkgs.nixlore.dev>
References: <60744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60744#issuecomment-489281071
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, here's a few tweaks-- what do you think? If you like them feel free to pick them, or just say so and I can do it or make a PR or w/e.  Just wanted to share even if this PR isn't merged yet.

* Build w/default clang instead of old clang5: https://github.com/dtzWill/nixpkgs/commit/666029014d3252ad4673e86cbb13380c075c0a07
* Move most inputs expected to be on PATH to nativeBuildInputs: https://github.com/dtzWill/nixpkgs/commit/a365a5a3891bd83b21d61a9e5ff0314c02417f9a -- least confident about this, but seems to work.  And honestly this package is very likely to not work either way for cross, so it's mostly on principle I guess.
* Editor integration: https://github.com/dtzWill/nixpkgs/commit/f9332ff1ff356ab79da6d6fcae8882ad65501f41 -- installs at least vim and emacs bits from upstream.  May need some post-processing / plumbing to actually be used, I can at least tackle that for vim at some point.  Even so, better to have them available for use (even if they need some minor moving around), since building takes so long xD.

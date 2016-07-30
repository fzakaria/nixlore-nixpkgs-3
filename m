From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs search hanging the system
Date: Sat, 30 Jul 2016 22:25:17 +0000
Message-ID: <6515.c236393217@nixpkgs.nixlore.dev>
In-Reply-To: <6515@nixpkgs.nixlore.dev>
References: <6515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6515#issuecomment-236393217
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guyzmo Ah, there’s two ways I use:
1. Install `nix-repl` and use auto-completion
2. Use search-tool of your choice (`grep -r`, `ack`, `ag`)  on nixpkgs to find good candidates (tip: `packagename.=` as regex string)

If we want to make that more end-user friendly:
3. Write a small script that automates the second trick and prints possible matches.
4. Write a caching package tool that only evaluates everything if that changed. Similar to `locate`. It should be easy, since is already added to the store and the backend for the tool could generate the indexing database in a nix expression.

I actually quite like the approach of 4.

There’s also an [online search](https://nixos.org/nixos/packages.html), but I don’t particularly like that, since a) it doesn’t reflect the local nixpkgs and b) it needs network access.

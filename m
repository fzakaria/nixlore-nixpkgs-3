From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: accept `--argv0` flag
Date: Sun, 30 Aug 2015 21:35:19 +0000
Message-ID: <9562.c136196476@nixpkgs.nixlore.dev>
In-Reply-To: <9562@nixpkgs.nixlore.dev>
References: <9562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9562#issuecomment-136196476
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that by default we might want to keep $0 unchanged when passing through the wrapper, although there's probably very few places where it matters. AFAIK the only larger group of $0 users are those utilities that change behavior depending on what symlink runs them.

That's right; the current default is for the wrapper to pass argv[0] through, and this patch doesn't do anything to change that. The problem is that when you wrap Firefox, the wrapper must set `argv[0]=/nix/store/...-firefox-.../bin/firefox` so it can find its runtime dependencies.

From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.entrypoints: Fix buildInputs
Date: Tue, 24 Apr 2018 23:58:06 +0000
Message-ID: <39449.c384116846@nixpkgs.nixlore.dev>
In-Reply-To: <39449@nixpkgs.nixlore.dev>
References: <39449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39449#issuecomment-384116846
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but I would've removed the [ ] instead

I prefer `optionals` for the same reason I would add braces to a single-line if statement: its easier to extend. But it doesn't really matter.

> backport required?

I don't know. I only noticed this because I was applying a recursive function to `propagatedBuildInputs` and it complained that it got a list when it expected a derivation. I didn't notice anything functional, maybe nix can deal with lists in `buildInputs`?

From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid package attributes starting with a digit
Date: Tue, 16 Jan 2018 13:21:22 +0000
Message-ID: <33897.c357957320@nixpkgs.nixlore.dev>
In-Reply-To: <33897@nixpkgs.nixlore.dev>
References: <33897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33897#issuecomment-357957320
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked that modifying the lexer to support IDs starting with an integer (and prioritizing INTs to IDs to disambiguate) does not affect parsing of any `.nix` file in Nixpkgs `master`. I am going to make a PR with this change (after adding tests). WRT this PR, I'd prefer that names in `all-packages.nix` continue to begin with digits; underscored aliases may be added to `aliases.nix`.

In https://github.com/NixOS/nixpkgs/commit/0b167040006f97e56eac60864112f46804e4f2de#r14008920 @edolstra said:

> Please don't start package names with a digit. It confuses nix-env and requires quoting of attributes.

But e.g. `nix-env -iA 2048-in-terminal` works, and the proposed change will obsolete quoting. (`nix-env -i 2048-in-terminal` works too.)

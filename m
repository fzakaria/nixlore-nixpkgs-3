From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-option: add `--nesting-limit` option to avoid infinite recursions
Date: Thu, 06 Feb 2020 21:35:37 +0000
Message-ID: <79360.c583122356@nixpkgs.nixlore.dev>
In-Reply-To: <79360@nixpkgs.nixlore.dev>
References: <79360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79360#issuecomment-583122356
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if printing large attr sets exactly once is what's desired, a combination of attr-set size checking and nesting limit would work:  Have the nesting limit be 1, but only increment it when stepping into into huge attr sets.  This allows small things like `security.sudo.extraRules` to be fully printed, but would prevent printing nixpkgs while already inside nixpkgs.

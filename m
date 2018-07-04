From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Wed, 04 Jul 2018 06:24:13 +0000
Message-ID: <42932.c402376058@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402376058
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue with this is that none of the current web interfaces for viewing Nix build logs know what to do with ANSI escape codes. It will probably show up as something like
```
[1;31mfnord[0m
```
when browsing a log in S3.

Nixpkgs used to use ANSI escapes heavily (for nested build logs) but people always complained about this so I removed it.

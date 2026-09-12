From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: Fix CA files
Date: Sat, 12 Sep 2026 18:10:23 +0000
Message-ID: <63029.c5647739399@nixpkgs.nixlore.dev>
In-Reply-To: <63029@nixpkgs.nixlore.dev>
References: <63029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63029#issuecomment-5647739399
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sets `CAFile` (upper-case F), but the configuration option in [the manual](https://www.stunnel.org/manual.html) is `CAfile` (lower-case F).  So I'm confused how this change had any effect.

I carried over this misspelled `CAFile` in the module free-from refactoring in https://github.com/NixOS/nixpkgs/pull/152065 without noticing the problem.

I only just now noticed the problem when looking at one of my generated `/etc/stunnel.cfg` files and I see that it has both a `CAfile` line that I specified that's being used and an additional `CAFile` line from this default that I don't think does anything.

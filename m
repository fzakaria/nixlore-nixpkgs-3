From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tortoisehg: 3.7.1 -> 3.7.3, refactor
Date: Fri, 22 Apr 2016 11:12:49 +0000
Message-ID: <14892.c213383143@nixpkgs.nixlore.dev>
In-Reply-To: <14892@nixpkgs.nixlore.dev>
References: <14892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14892#issuecomment-213383143
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, an open question - how to ensure that `TortoiseHg` matches it's `mercurial` version, to prevent failures like #14481. Current thoughts:
- add a comment to `mercurial` package: "when updating, update tortoisehg too"
- assert `tortoisehg` version equals mercurial version. This is really the case for `tortoisehg`
- show warning when versions do not match
- package `mercurial` of specific version for tortoisehg. This conflicts with policy of nixpkgs, but IMHO we should have several versions of mercurial available. For example, `mercurial` versions 3.5+ up to 3.7 had partially broken support for largefiles on windows (client side)

From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Fri, 21 Aug 2015 12:26:08 +0000
Message-ID: <8567.c133409465@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-133409465
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, we should remove `leaveDotGit`. That flag is just a mistake. As far a I know, the contents of `.git` do not have a canonical representation guaranteed to be stable across Git versions, so attempts to make this "deterministic" are doomed to fail. (Note it's not just a matter of determinism, but also of Git not changing. We don't want the hash to change even when the git dependency to fetchgit is upgraded.)

For packages that really need `.git`, the solution is to just tar the entire tree and put it some place where it can be downloaded using `fetchurl`.

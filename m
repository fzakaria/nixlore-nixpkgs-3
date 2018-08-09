From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate propagatedUserEnvPkgs
Date: Thu, 09 Aug 2018 10:30:04 +0000
Message-ID: <43049.c411713026@nixpkgs.nixlore.dev>
In-Reply-To: <43049@nixpkgs.nixlore.dev>
References: <43049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43049#issuecomment-411713026
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure symlinking is better than propagating. For example, if I install package A (which symlinks parts of B) *and* package B, then the user environment builder might fail due to collisions between A and B. (Not entirely sure about that though - it might be that the collision check is on canonicalized symlink targets.)

Also, symlinking is potentially more expensive (since you have to symlink an unbounded number of files).

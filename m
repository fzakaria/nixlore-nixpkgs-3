From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack --nix" can't link postgresql-simple in recent versions of Nixpkgs
Date: Sun, 07 Aug 2016 09:04:46 +0000
Message-ID: <17575.c238071702@nixpkgs.nixlore.dev>
In-Reply-To: <17575@nixpkgs.nixlore.dev>
References: <17575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17575#issuecomment-238071702
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bisect confused me as well, for the same reason.

The two nixpkgs revisions shown above are nixos-unstable channel releases from hydra. The bisect narrowed it down to good: e7c8c09, 00e8e4c   bad: 2814494.

As to the cause, I can only speculate. Maybe GHC 8.0.1 is incompatible with binutils 2.26.1.

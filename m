From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Mon, 01 Jun 2020 16:55:19 +0000
Message-ID: <86699.c636984148@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-636984148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `make-package-set.nix`, I think this PR currently breaks callHackage, which assumes all-cabal-hashes to be a tarball. The most direct solution is to revert it to be a tarball, and unpack it only when regenerating the package set. As an added benefit I think I can save a lot of time on slow filesystems by using the tarball via ratarmount. In the long term the direct use of the cabal tarball that peti suggested would probably be most appropriate.

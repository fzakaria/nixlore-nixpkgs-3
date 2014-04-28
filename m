From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create the haskellPackages_782 namespace
Date: Mon, 28 Apr 2014 20:49:15 +0000
Message-ID: <2352.c41611574@nixpkgs.nixlore.dev>
In-Reply-To: <2352@nixpkgs.nixlore.dev>
References: <2352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2352#issuecomment-41611574
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd like to avoid having two active Haskell packages sets at the same time. For starters, we'll end up having every Haskell binary listed twice in the output of `nix-env -qa \*` if we make that change, and it's kind of non-deterministic, which version `nix-env -i foo` would choose.

Related to https://github.com/NixOS/nixpkgs/issues/2400.

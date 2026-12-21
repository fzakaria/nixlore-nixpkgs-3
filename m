From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Mon, 21 Dec 2026 15:28:12 +0000
Message-ID: <506145.c7917239199@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#issuecomment-7917239199
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks @gonsolo for the review. I rebased the branch on the latest master and added the requested entry to `disabledTests`:

https://github.com/NixOS/nixpkgs/blob/d1b65e9dc0ddbeb7ad82848fca7c09b213d617c1/pkgs/development/python-modules/click-extra/default.nix#L86-L88

The `PR` workflow of the new head passes on x86_64-linux, aarch64-linux and aarch64-darwin:
https://github.com/NixOS/nixpkgs/actions/runs/50831265494

I also built the five attributes in a local aarch64-linux NixOS VM on the same tree (`bbe4cf31`): every test passed.

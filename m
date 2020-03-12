From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Thu, 12 Mar 2020 15:17:15 +0000
Message-ID: <77752.c598245354@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-598245354
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy 
So you think we should keep lock files?
Well, I have no idea about how to avoid nixpkgs growing too fast.
And since we don't (and cannot) port all npm/rust packages, these dependency derivations are single-use and not able to override/customize like regular packages. We may not benefit much from these locks.

@jonringer 
There is already [an example](https://github.com/NixOS/nixpkgs/blob/e113100be0207ec2cfd54c39a069b823aa56f58e/pkgs/applications/version-management/sourcehut/fetchNodeModules.nix) about vendoring `node_modules`.
Maybe I can move it to top-level for easier using.

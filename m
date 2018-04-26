From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Thu, 26 Apr 2018 12:24:12 +0000
Message-ID: <39515.c384621645@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-384621645
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On how this helps to implement #12877.

After said changes different implementations of #12877 become trivial. You just change the way the package expressions get generated from `package-list.nix`. For instance.

- Current nixpkgs way: just map everything with `callPackage`.
- Old SLNOS way: map everything with `callPackageWithConfig`.
- New SLNOS way: map everything with `callMaybeUFPackageWithConfig` (grep `mkUFDerivation` in https://github.com/NixOS/nixpkgs/issues/36229).

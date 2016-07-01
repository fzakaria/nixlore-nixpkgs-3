From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate Hackage/LTS nix expressions on the fly rather than have them in the repo
Date: Fri, 01 Jul 2016 12:56:20 +0000
Message-ID: <16130.c229939552@nixpkgs.nixlore.dev>
In-Reply-To: <16130@nixpkgs.nixlore.dev>
References: <16130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16130#issuecomment-229939552
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import-from-derivation is not forbidden on Hydra. E.g. the Debian and RPM functions use it. However, it's a bad idea because it can cause a significant amount of building at evaluation time. (E.g. if there is a stdenv change and Hydra evaluates a call to `rpmClosureGenerator`, then `hydra-evaluator` may spend a few hours building stdenv locally.)

Import-from-derivation is however forbidden in read-only mode, so it would break `nix-env -qa`.

There is an orthogonal issue of whether a call to the builtin `fetchTarball` function should be allowed in restricted mode. Currently it isn't, but it was my intent to allow it when `fetchTarball` has a hash argument (i.e. `fetchTarball { url = http://bla; sha256 = "..." }` would always be allowed, but `fetchTarball http://bla` wouldn't be).

From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mass-replace deprecated usage of find -perm (Fixes #9044)"
Date: Thu, 03 Sep 2015 13:56:31 +0000
Message-ID: <9603.c137456599@nixpkgs.nixlore.dev>
In-Reply-To: <9603@nixpkgs.nixlore.dev>
References: <9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9603#issuecomment-137456599
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for a shim - just pass the right flags based on the platform. See e.g. `xargsFlags` and `stripAllFlags` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/strip.sh#L33) which are overriden on Darwin (https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix#L50).

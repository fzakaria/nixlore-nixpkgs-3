From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate Hackage/LTS nix expressions on the fly rather than have them in the repo
Date: Fri, 01 Jul 2016 13:31:50 +0000
Message-ID: <16130.c229947270@nixpkgs.nixlore.dev>
In-Reply-To: <16130@nixpkgs.nixlore.dev>
References: <16130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16130#issuecomment-229947270
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding import-from-derivation, we could allow substitution (but not building) in read-only mode. So if `nix-env -qa` encounters `import autoHackageSrc`, and the output of `autoHackageSrc` exists in the binary cache, it would be downloaded. Otherwise it would throw an exception (which `nix-env` should handle in some graceful way). That should cover most users.

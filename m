From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: Recurse into attrs, fix build and remove unneeded overrides
Date: Fri, 13 Jul 2018 18:46:23 +0000
Message-ID: <43444.c404920216@nixpkgs.nixlore.dev>
In-Reply-To: <43444@nixpkgs.nixlore.dev>
References: <43444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43444#issuecomment-404920216
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to add packages to Hydra without making them show up in ```nix-env```? I think one package set uses this but I can’t remember which one.

I think if we do recurseIntoAttrs for idris, we should make sure all of the names are prefixed properly with something like ```idris-```. A lot of times there will be conflicts with global vs language-specific package names. This can screw up things like ```nix-env -u```.

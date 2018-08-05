From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Sun, 05 Aug 2018 19:40:48 +0000
Message-ID: <44183.c410542872@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-410542872
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I found the problem.  The shader cache (for radeonsi) is keyed on:

- cache format version
- mtime of mesa shared library
- mtime of llvm shared library
- gpu name
- cpu pointer size
- driver flags

Obviously the mtimes aren't going to be meaningful /nix/store/.

It would be pretty simple to add the driver derivation path to the cache key.  We could do this with a patch in nixpkgs, and we probably should, so we can protect existing releases.  As far as upstreaming it, I don't know, maybe have it always include the absolute paths as well as the mtimes?  Maybe add a config flag for a hash key?

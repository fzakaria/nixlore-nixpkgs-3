From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current ghc-8.8.3 has been corrupted in Hydra cache
Date: Wed, 01 Apr 2020 14:28:31 +0000
Message-ID: <83971.c607283164@nixpkgs.nixlore.dev>
In-Reply-To: <83971@nixpkgs.nixlore.dev>
References: <83971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83971#issuecomment-607283164
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I mixed up my command line syntax. It is

> nix-store --verify-path ...

and 

> nix-store --repair-path ...

..., of course.

Unfortunately, I don't have the broken store path any longer, because I re-built it locally. I didn't have the presence of mind to keep a copy of the broken one.

Anyhow, I am surprised that no-one else can observe the problem with `--verify-path`. Maybe my store got corrupted locally somehow? I just assumed that wouldn't be possible because it's mounted read-only.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Mon, 25 May 2020 00:23:24 +0000
Message-ID: <88821.c633322702@nixpkgs.nixlore.dev>
In-Reply-To: <88821@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#issuecomment-633322702
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've licensed this as public domain, as the decompilation itself is that.

There's no explicit license statement or copyright waiver in the repository that I can see, and as the [reverse-engineered source code](https://github.com/n64decomp/sm64) it's based on is [modified decompiler output](https://arstechnica.com/gaming/2020/05/beyond-emulation-the-massive-effort-to-reverse-engineer-n64-source-code/) that compiles to an executable bit-identical to the original, it seems almost certain to me that it's legally a derivative work of the original game. As cool as this project is, I think the package must at least be marked as unfree; it would be a massive liability for Hydra to distribute binaries of it.

*Edit:* Ah, I guess Hydra couldn't build this anyway since this relies on a copy of the original ROM. I'm not sure it's ideal to have a package depend on an absent fixed-output derivation like this, though I don't have better options off the top of my head (an argument to the package feels like the cleanest thing, but that won't work with `callPackage`). It seems like the `extract_assets.py` script supports multiple versions of the ROM, whereas fixing the hash in the package means you can only use one specific release.

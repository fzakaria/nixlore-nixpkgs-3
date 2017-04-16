From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Sun, 16 Apr 2017 13:20:27 +0000
Message-ID: <24717.c294351473@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-294351473
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not as easy as I imagined.  I somehow didn't implement the explicit choice of outputs into `nix-env` (e.g. `nix-env -iA nixpkgs.nix.man`);  I don't remember why.  Still, I don't think that part is important and there seem to be enough tools in Nix to handle this purely from nixpkgs, though it's all complicated by our various ways of using `buildEnv` &ndash; we probably don't want this choice in nixpkgs config to affect all `buildEnv` occurrences in nixpkgs...

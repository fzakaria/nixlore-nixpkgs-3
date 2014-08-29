From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] stdenv modularization
Date: Fri, 29 Aug 2014 09:06:37 +0000
Message-ID: <3847.c53853232@nixpkgs.nixlore.dev>
In-Reply-To: <3847@nixpkgs.nixlore.dev>
References: <3847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3847#issuecomment-53853232
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's better if I move my branch to NixOS/nixpkgs so we can work on it there.

However, I'm not sure I agree with some of 7b2c0e3a612a0325e4fad3989727f5f1b7be51f4. Stuff like `add-build-inputs.sh` is really the core of stdenv, so moving it out of `setup.sh` doesn't really make things easier to comprehend. That also goes for other required stuff like `pretty-print.sh`, `util-hook-handling.sh`, etc. You can't really leave them out because other parts of setup.sh depend on them.

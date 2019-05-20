From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No -lgfortran when gcc and gfortran are installed
Date: Mon, 20 May 2019 07:14:57 +0000
Message-ID: <61736.c493865712@nixpkgs.nixlore.dev>
In-Reply-To: <61736@nixpkgs.nixlore.dev>
References: <61736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61736#issuecomment-493865712
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh well, much later (after giving up) I saw https://github.com/NixOS/nixpkgs/issues/20270. I was able to fix by requiring `pkgs.gfortran.cc` as a build input, and omitting gcc. This is pretty unintuitive, and I'm not sure how it would translate to (e.g.) NixOS `configuration.nix`.

Is it even possible to have this work as I'd (naively) expect it to by simply having gcc and gfortran both available at build time?

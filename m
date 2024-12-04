From: "netogallo" <netogallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Wed, 04 Dec 2024 15:51:38 +0000
Message-ID: <6227.c2517844829@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-2517844829
X-GitHub-Login: netogallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Sorry for jumping into this discussion out of nowhere, but I think that @peti has a good point as I was just bitten by thins as well. I understand the concerns of including `/usr/bin/sh` and `/usr/bin/env` by default. At the same time, there is a standard on what a "well written" shell script is and it is a shame that nix cannot directly use them.

Given that nix can build an entire (and amazing) operating system, it would surely be feasible to give users declarative control to also build "build environments" -- or at the very least it's root filesystem. Then if a package makes assumptions about the filesystem, this can be easily and declaratively addressed while also maintaining reproducibility. Has something like this been considered already?

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for `nix-build` to have a flag that disables the `checkPhase`.
Date: Fri, 08 Feb 2019 01:52:50 +0000
Message-ID: <55425.c461663346@nixpkgs.nixlore.dev>
In-Reply-To: <55425@nixpkgs.nixlore.dev>
References: <55425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55425#issuecomment-461663346
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will probably require changing how Nix works. Right now if you set ```doCheck = false``` everywhere, Nix will try to rebuild all of your packages with ```doCheck = true``` and you can't use the binary cache. We need a way to tell Nix that some attrs are "impure" and to not put them in the .drv file.

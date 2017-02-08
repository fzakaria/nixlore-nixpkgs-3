From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell sets $PYTHONPATH, normal environment does not
Date: Wed, 08 Feb 2017 13:40:06 +0000
Message-ID: <22548.c278331192@nixpkgs.nixlore.dev>
In-Reply-To: <22548@nixpkgs.nixlore.dev>
References: <22548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22548#issuecomment-278331192
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to install python with some packages, for use by a vim plugin (CoVim). This means I want that setup to be available in my regular shell. However, even though I can properly import all the packages in a python prompt, vim cannot access them because the $PYTHONPATH is not set. 

Other programs should not rely on a global `$PYTHONPATH`. Instead, they should make sure they point to the Python environment that should be used.

> When I make the same packages available with nix-shell, it sets the $PYTHONPATH and everything works fine.

`nix-shell` is a shell for development of packages/expressions. A setup-hook builds up `$PYTHONPATH`. This shouldn't be relied on outside of `nix-shell`.

> and activated with nix-env -if python.nix. Running import twisted in python works fine, but loading CoVim gives an error. echo $PYTHONPATH shows the variable is empty.

That's because `CoVim` is not aware of this Python environment.

Do we have `CoVim` in Nixpkgs? I cannot find it. In any case, this should be fixed in the expression of `CoVim`.

From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compilers/ghcjs/base.nix: Take ghcjsNodePkgs as argument
Date: Thu, 09 Feb 2017 18:20:32 +0000
Message-ID: <22574.c278727453@nixpkgs.nixlore.dev>
In-Reply-To: <22574@nixpkgs.nixlore.dev>
References: <22574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22574#issuecomment-278727453
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    "${pkgs.path}/pkgs/development/compilers/ghcjs/base.nix"

this one gives you

    /nix/store/<hash>-packages/pkgs/…

because when you reference a path (in this case `pkgs.path` is the path to the nixpkgs folder) it will copy that in the store first, return the store path as drv, convert it to a string (because you dereference the drv in the string) and concatenate it.

    (pkgs.path + "/pkgs/development/compilers/ghcjs/base.nix")

Apparently you can concatenate paths with `+` as well. Not sure if that’s a bug or intended.

    let ghcjsNixDir = "${pkgs.path}/pkgs/development/compilers/ghcjs"; in "${ghcjsNixDir}/base.nix"

Same as the first with one more indirection of the generated string.

    let ghcjsNixDir = pkgs.path + "/pkgs/development/compilers/ghcjs"; in "${ghcjsNixDir}/base.nix"

Same as the second, but the path is dereferenced in the string and the folder copied to the store.

You can test that out by simply pasting it into `nix-repl`.

Anyway, why are you using `pkgs.path` in the first place? I don’t see any reason to use that, basically ever. I didn’t even know it exists (`<nixpkgs>` should be the same thing).

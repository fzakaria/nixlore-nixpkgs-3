From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging]freeglut: 3.0.0 -> 3.2.1
Date: Fri, 20 Dec 2019 01:50:48 +0000
Message-ID: <70235.c567753164@nixpkgs.nixlore.dev>
In-Reply-To: <70235@nixpkgs.nixlore.dev>
References: <70235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70235#issuecomment-567753164
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The freeglut-3.2.1 setup does not produce a lib/pkgconfig/freeglut.pc file, only a glut.pc. However,
> packages like Haskell's GLUT seem to require it

I also just found this, using the community-sponsored [static-haskell-nix CI server](https://buildkite.com/nh2/static-haskell-nix/builds/204) (yey).

The `freeglut` name is patched in by nixpkgs: https://github.com/NixOS/nixpkgs/blob/e46abc6b8dd0779d566e6d80f9421c0df6a9f331/pkgs/development/haskell-modules/patches/GLUT.patch#L9

Since here: https://github.com/NixOS/nixpkgs/commit/22281009b7af633398d3cb315321b83483f884bd#commitcomment-36514552

I'll make a PR to fix it.

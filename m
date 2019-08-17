From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua fails to build when cross-compiling
Date: Sat, 17 Aug 2019 10:21:24 +0000
Message-ID: <66742.c522225082@nixpkgs.nixlore.dev>
In-Reply-To: <66742@nixpkgs.nixlore.dev>
References: <66742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66742#issuecomment-522225082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to try `luajit` as a quick work-around... only for some reason it needs build and host to have the same pointer size &ndash; but one can usually choose x86_64 or i686 as build (i.e. on -linux), e.g.
```
nix build -f . --arg crossSystem '(import ./lib).systems.examples.armv7l-hf-multiplatform' --argstr system i686-linux luajit
```
(tested the build now on current unstable: 8746c77a)

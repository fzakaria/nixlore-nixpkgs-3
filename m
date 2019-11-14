From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Question] Using AMDVLK on NixOS? (Does it even matter?)
Date: Thu, 14 Nov 2019 17:39:11 +0000
Message-ID: <51123.c553997410@nixpkgs.nixlore.dev>
In-Reply-To: <51123@nixpkgs.nixlore.dev>
References: <51123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51123#issuecomment-553997410
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started investigating:
- AMDVLK repo is here: https://github.com/GPUOpen-Drivers/AMDVLK
- It uses CMake to build and depends on a bunch of different repos, they're pulled in according to this definition https://github.com/GPUOpen-Drivers/AMDVLK/blob/master/default.xml
- The CMake files seem to depend on a certain directory structure
- It's also packaged in AUR: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=amdvlk

I'd love to contribute the needed derivations, I do need some help figuring out:
Should it be possible to reuse existing derivations? (`spirv-headers`, `spirv-tools`, `glslang`)
What about their fork of `llvm-project`?
I suppose I'll figure it out today when trying to build
How am I meant to pull in multipe repos in a single derivation?

Installation instructions mention replacing existing `icd.json` files with the ones provided in the repo, I have a hard time figuring out how this would apply to NixOS

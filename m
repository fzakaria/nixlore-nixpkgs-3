From: "benmos" <benmos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS builds failing
Date: Wed, 30 Dec 2015 09:27:07 +0000
Message-ID: <12030.c167965062@nixpkgs.nixlore.dev>
In-Reply-To: <12030@nixpkgs.nixlore.dev>
References: <12030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12030#issuecomment-167965062
X-GitHub-Login: benmos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been building stuff on top of Ryan's try-reflex.nix - which you could presumably use even if you're not using Reflex itself.

There are 'develop' and 'improved-base' branches of it depending on whether you want GHCJS old-base or improved-base respectively.

It also includes some weak-reference fixes which Ryan has recently done which haven't yet made it into the main GHCJS (shims) which is another reason to recommend it.

(eg https://github.com/benmos/reflex-dropzone https://github.com/benmos/reflex-dropzone master / improved-base branches is an example of a GHCJS project built on top of try-reflex.nix)

--Ben

> On 30 Dec 2015, at 07:51, Ben Ford <notifications@github.com <mailto:notifications@github.com>> wrote:
>
> Looks like ghcjs builds have been failing for a few days:
>
> http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.haskell.compiler.ghcjs.x86_64-linux http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.haskell.compiler.ghcjs.x86_64-linux
> I'm getting errors like this:
>
> Configuring ghcjs-0.2.0...
> Setup: At least the following dependencies are missing:
> aeson >=0.7 && <0.10,
> haskell-src-exts ==1.16.*,
> optparse-applicative ==0.11.*,
> syb >=0.4 && <0.6
> builder for ‘/nix/store/lqxxispgglfncfa59f2x6kry4vh9sg0f-ghcjs-0.2.0.drv’ failed with exit code 1
> cannot build derivation ‘/nix/store/0qn68lwrf0vffq0c30hkqkqrgqzybg3c-ghcjs-0.2.0.drv’: 1 dependencies couldn't be built
> error: build of ‘/nix/store/0qn68lwrf0vffq0c30hkqkqrgqzybg3c-ghcjs-0.2.0.drv’ failed
> /home/ben/.nix-profile/bin/nix-shell: failed to build all dependencies
> I think my error might be due to #10215 <https://github.com/NixOS/nixpkgs/issues/10215> though.
>
> Does anyone have a working shell.nix for GHCJS they can point me to?
>
> —
> Reply to this email directly or view it on GitHub https://github.com/NixOS/nixpkgs/issues/12030.

From: "dredozubov" <dredozubov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: broken link update
Date: Sun, 24 Nov 2019 09:17:06 +0000
Message-ID: <73984.c557871038@nixpkgs.nixlore.dev>
In-Reply-To: <73984@nixpkgs.nixlore.dev>
References: <73984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73984#issuecomment-557871038
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, it worked for me. I was able to build `rustc` and `darwin.apple_sdk` yesterday with `nix build nixpkgs.rustc -I nixpkgs=.` with this branch. At the same time I can see the sha256 mismatch with `13xq34sb7383b37hwy076gnhf96prpk1b4087p87xnwswxbrisih` if I run it today. I don't know how is that possible, but I'll amend the branch to reflect that nevertheless.

On the side note, if I run `nix-build '<nix/fetchurl.nix>' --argstr url "http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg" --argstr sha256 0000000000000000000000000000000000000000000000000000 --option substituters ''`, I get:
```
these derivations will be built:
warning: Nix search path entry '/Users/dr/.nix-defexpr/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/9fsd57072mqsja7sir5a8yvx3djy0dkk-DevSDK_OSX1012.pkg.drv
building '/nix/store/9fsd57072mqsja7sir5a8yvx3djy0dkk-DevSDK_OSX1012.pkg.drv'...
objc[24910]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called.
objc[24910]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.
builder for '/nix/store/9fsd57072mqsja7sir5a8yvx3djy0dkk-DevSDK_OSX1012.pkg.drv' failed due to signal 6 (Abort trap: 6)
error: build of '/nix/store/9fsd57072mqsja7sir5a8yvx3djy0dkk-DevSDK_OSX1012.pkg.drv' failed
```
which I haven't ever seen before.

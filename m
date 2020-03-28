From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sat, 28 Mar 2020 14:43:03 +0000
Message-ID: <61253.c605456497@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-605456497
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding enableFfmpeg for opencv3 doesnt seem to do anything, so it seems like that's not the issue? <-- Edit: I think I meant to say "so it seems like that's the issue?"

This seems to work:
```
nix-build -I nixpkgs=/bakery2/oven1/gitcache/nixpkgs -E 'with import (fetchTarball { url = "https://github.com/NixOS/nixpkgs/tarball/refs/pull/61253/head";}) { overlays = [ (self: super: { opencv3 = super.opencv3.override {enableFfmpeg = true;}; }) ]; }; python37Packages.deeplabcut' -v
```
but adding the override in the buildInputs doesnt work for me for some reason?

I asked about running tests in https://github.com/AlexEMG/DeepLabCut/issues/639#issuecomment-605494051

Unrelated, @tbenst see the thread I highlighted you / the upstream thread, devs say we should bump our version because theres some good updates.

To conclude currently:
- opencv3 with ffmpeg works.
- Why does `(opencv3.override { enableFfmpeg = true; })` not work? - or at least whatever I did didn't work.
- bump the version when it's fixed

Edit: merged multiple posts

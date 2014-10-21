From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 21:25:28 +0000
Message-ID: <2689.c60001473@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60001473
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that the build machine used by Hydra has that ancient Haddock version lying around somewhere in `/usr/local/bin` or whatever, and for some reason the GHC build ends up installing that old binary from an impure location into `$out`. I'm pretty sure this error would disappear if we had a pure stdenv on Darwin, i.e. if we could run builds in a chroot environment. 

Anyway, as a first step we can disable all Hydra Haskell builds for Darwin, so people will no longer receive broken binaries from there. I'll commit the change in a minute.

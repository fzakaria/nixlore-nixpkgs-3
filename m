From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Mon, 06 Oct 2014 09:03:13 +0000
Message-ID: <2689.c57990848@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-57990848
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m-a-t, I've marked `hinotify` Linux-only in 972808f, so now it's no longer possible to build it on Darwin.

The Darwin build of `git-annex` was recently broken in Nixpkgs. I've guessed a fix in 06a62d4, but I don't have access to a Mac, so I cannot test whether it actually did the trick. If you still see build errors, please let me know.

Please note that the binary channel lags behind the `master` branch, so it's not uncommon for builds to succeed (or fail) in the current version of Nixpkgs even though they fail (or succeed) in the version that's distributed in binary form. If you build the package from source using the exact same version of Nixpkgs that the channel is built from, you should have the exact same binary output.

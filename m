From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reinstate GHC v8.0.1
Date: Wed, 18 Oct 2017 06:42:45 +0000
Message-ID: <29791.c337475515@nixpkgs.nixlore.dev>
In-Reply-To: <29791@nixpkgs.nixlore.dev>
References: <29791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29791#issuecomment-337475515
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin, adding any other, currently unsupported version of `ghc` into Nixpkgs by way of a local override is easy. Making sure that it builds successfully in the face of frequent updates to `gcc`, `coreutils`, `binutils`, etc. is not quite as easy, but it's doable. Making sure that the old compiler builds a non-trivial Haskell package set is hard.

If you constrain yourself to release branches, then you should be fine (since major changes typically don't make it into those branches, so you have a stable environment). If you want to do this kind of thing on the current `master` branch of Nixpkgs, then it's going to be a bit of an effort.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Mon, 10 Sep 2018 20:39:50 +0000
Message-ID: <45328.c420052967@nixpkgs.nixlore.dev>
In-Reply-To: <45328@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#issuecomment-420052967
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did the old version import some dependencies for xorg via `inherit (buildPlatform) ...;`? Does this break cross?

So first of all, I think you meant `buildPackages`. And to answer your question, yes, it is needed because `callPackagesWith pkgs` is being used directly. See the unfortunate "splicing' stuff that goes into normal `callPcakges`. `callPackagesWith pkgs` doesn't get that, and so is missing packages.

Now that `splicePackages` is exposed, however, you can let-bind a `callPackageWithoutXorg` which will obviate the need to sort specific packages by hand.

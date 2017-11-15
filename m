From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 15 Nov 2017 08:33:26 +0000
Message-ID: <31150.c344521506@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-344521506
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had problems on Darwin, which turned out to be rather easily fixed: I just searched for `.so` in `rust-utils.nix` and replaced all instances with a conditional variable that turns into `.dylib` on Darwin.

It's not clear how I would make a pull request into your pull request, but my patch is at https://github.com/dapphub/nixpkgs/tree/carnix so I guess you can cherry pick it and update your pull request.

From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build profiling libraries in 'haskellPackages' by default?
Date: Wed, 05 Apr 2017 13:15:29 +0000
Message-ID: <22340.c291857386@nixpkgs.nixlore.dev>
In-Reply-To: <22340@nixpkgs.nixlore.dev>
References: <22340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22340#issuecomment-291857386
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles at LumiGuide I recently wrapped all our Haskell executables in [`justStaticExecutables`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/lib.nix#L83) and I was very happy with the results. For our image analysis server:

* closure size went from 2490.53 MiB to 1668.72 MiB.
* output size went from 26.70 MiB to 22.87 MiB.

So I don't have a problem anymore with option 2.

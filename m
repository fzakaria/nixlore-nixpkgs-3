From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Sat, 05 Nov 2022 10:41:13 +0000
Message-ID: <34376.c1304493789@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-1304493789
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but [hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.pandoc.x86_64-linux#tabs-charts](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.pandoc.x86_64-linux#tabs-charts) shows a closure size of only 223MiB. Am I measuring incorrectly?

This PR was mostly about `pandoc` referencing `ghc`, as pointed out in [the 1st comment of this thread](https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-362634650). Now, on `master` it's not, you can test this for yourself with `nix why-depends` or `nix-store --query --references`.

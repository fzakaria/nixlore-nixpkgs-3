From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In a nix-shell, ghc should ignore user-installed packages that conflict with nix-installed packages
Date: Mon, 20 Nov 2017 09:42:23 +0000
Message-ID: <31674.c345642346@nixpkgs.nixlore.dev>
In-Reply-To: <31674@nixpkgs.nixlore.dev>
References: <31674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31674#issuecomment-345642346
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And what do I do with that understanding?

You don't install packages outside of a sandbox unless you need them for other builds. You are not surprised if globally installed packages show up in your package list. You don't call customer support and blame GHC or Nix if a globally installed package shows up in your package list and is chosen in a build context where you did not expect it. Generally speaking, people who understand what they are doing don't install Haskell libraries into their home directory but rather use sandboxing (or `cabal new-build`) precisely because this kind of problem will arise otherwise. Futhermore, people who know what they are doing don't expect a `nix-shell` build environment to be "pure" just because they pass a command line flag that says so. If you want pure builds, you must run them in a protected sandbox, like Nix actually does for you.

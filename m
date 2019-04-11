From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eggnog-mapper: init at 1.0.3
Date: Thu, 11 Apr 2019 20:05:55 +0000
Message-ID: <58905.c482291551@nixpkgs.nixlore.dev>
In-Reply-To: <58905@nixpkgs.nixlore.dev>
References: <58905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58905#issuecomment-482291551
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using this package requires one of hmmer or diamond to be present

How are these accessed by `eggnog-mapper`? Are they just called as binaries, expecting them to be in `PATH`? If so, they should probably be pinned down to specific dependencies. There are a couple of ways of doing this - probably best to look at using `makeWrapper` (see https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions) to force the `PATH` seen by the eggnog executable.

As for making them "optional" - you can make the arguments to the toplevel function "optional" by giving them a "default" of `null` - e.g. `..., diamond ? null, ...`. If you do this you'll probably want to use an `assert` statement to ensure they're not **both** `null`. Then where you're _using_ these variables you'll be wanting to cope with the fact that either of them _could_ be `null`.

At some point you'll have to make a decision though over which of them you'll want to be depended on by the "default" package that gets built by hydra.

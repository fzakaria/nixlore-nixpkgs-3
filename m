From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Tue, 10 Jan 2017 19:59:46 +0000
Message-ID: <21734.c271681379@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271681379
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern with updating nix files programmatically is that the space of possible nix files is far larger than anything we can reason about statically.

```nix
fetchgit {
  url = "blah";
  sha256 = "omg";
}
```

is pretty easy to track and update programmatically, but what about this?

```nix
let
  apply = x: y: x y; # or `x: x` :)
in apply fetchgit { url = "blah"; sha256 = "zomg"; }
```

Should it update that? Take for example what I used to have in `goPackages` (now defunct, but I still maintain that it was a good idea), which factored out a ton of repetition from a bajillion `fetchFromGitHub` calls by programmatically computing the arguments to them due to commonalities with how Go packages work.

My fear with something like `update-nix-fetchgit` is that it effectively disincentivizes abstraction/DRY, and makes it so that you either get auto-updates or avoid repetition. And who's going to opt out of auto-updates? So instead we end up with a bunch of first-order calls to `fetchgit` all over the place.

Edit: to be clear, this is a more general concern than just `update-nix-fetchgit` or even Nix. In general, machine manipulation of code feels like a way to circumvent proper data modeling exercises that would clarify the underlying commonalities.

Edit 2: some previous thoughts on related topics: https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-256014849, https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-256913029, https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-256914402

Edit 3: https://github.com/NixOS/nix/issues/520 almost feels like the real crux of the matter, but that's even more speculative

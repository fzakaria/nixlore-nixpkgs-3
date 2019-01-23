From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Wed, 23 Jan 2019 19:21:59 +0000
Message-ID: <53436.c456932236@nixpkgs.nixlore.dev>
In-Reply-To: <53436@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#issuecomment-456932236
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, not not-TOFU since it's TOFU, but automated for you, but isn't `nix-prefetch` TOFU in that sense (in the current implementation)?

And right again, this would need the implementation details of *further checks* to be made in nixpkgs, since there is no introspection possible here as to making further checks.

[samueldr/nix-universal-prefetch#1](https://github.com/samueldr/nix-universal-prefetch/issues/1) is a tracking issue if you want to reference it in the future.

* * *

As for autocomplete, there's an annoying hard problem here: there is no way to introspect deep enough to show all arguments. Let's use `fetchFromGitHub` as an example, all of *its* arguments are discoverable, but it will pass-through some arguments to either `fetchurl` or `fetchgit`, depending on some conditions. What could be done, though, is to supplement the list of discovered arguments with a list of known arguments, either through making "dumb" passthrough arguments inside nixpkgs, or inside nix-universal-prefetch. (Implementation inside nixpkgs is probably preferrable.)

* * *

And thanks for the interest :).

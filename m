From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Sun, 19 May 2019 20:14:24 +0000
Message-ID: <61684.c493787965@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-493787965
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you're right it only fails with `bundler`. (Seems I never internalised there was `bundle` and `bundler` and that they could differ in behaviour?)

I'm have prepared a couple tests to see how the behaviour compares, it is descriptive of the situation, and not necessarily prescriptive; meaning that you do what you feel is right with the data.

Though, I am not confident that the test tests @immae's case.

* * *

The stuff required to run it:

 * https://gist.github.com/samueldr/597a0a44671e0b4150c332b37b485d88

Results:

 * https://gist.github.com/samueldr/005d9f3c25590b7a74a5501a82c07a64

* * *

My take on the results:

 * Between 18.09 and 19.03 there was a change that made `bundle` not work with the non-default ruby. (Excluding 2.6.)
 * The PR currently doesn't seem to cause regressions for using `bundle` and `bundler` imperatively compared to the current state of `nixos-unstable`.

Additionally, I do not know what should be happening with `bundler` vs `bundle`.

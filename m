From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Wed, 16 Aug 2017 16:44:15 +0000
Message-ID: <28057.c322831191@nixpkgs.nixlore.dev>
In-Reply-To: <28057@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#issuecomment-322831191
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides, I don't see how set -u is really a good match for stdenv code since a huge number of the variables are optional / valid to have unset

If we change Nix to define empty env vars for empty strings, we can avoid most. In conjunction with adding things like `doCheck ? false` and `inherit doCheck` to the definition of `mkDerivation`, we can get rid of most of these. I hope to do that by 18.03/1.12.

> the potential minefield of forgetting to use it where necessary.

The whole point of this change is *noticing* and fixing a missing `${..-}` is *far* easier than fixing an unintentionally undefined variable without `set -u`. This change will certainly cause less pain overall.

----

Also consider that `set -u` bound checks, and I'm doing quite a bit of thorny array traversals in https://github.com/NixOS/nixpkgs/pull/26805 . That PR is going to be too big no matter what, but the opportunity to move things out, e.g. the `set -u` change, would be nice. I do think even without that PR (which isn't reviewed in its final state or anything yet) this would be still be worth it for the reasons above, but thought I'd throw that out there, too.

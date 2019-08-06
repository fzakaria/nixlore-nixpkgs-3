From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: `compose` and `pipe` functions
Date: Tue, 06 Aug 2019 02:33:45 +0000
Message-ID: <38422.c518473021@nixpkgs.nixlore.dev>
In-Reply-To: <38422@nixpkgs.nixlore.dev>
References: <38422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38422#issuecomment-518473021
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra expressed some valid performance concerns with `pipe`, which are likely reason enough to drop that from inclusion in this PR.

I've just had a grep through the current repo state and could find another implementation of `compose` [introduced here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L9). Unfortunately github code search is a little rudimentary, but from a [brief look across other nix projects](https://github.com/search?&q=%22compose%22+language%3ANix&type=Code) the occasional implementation pops up elsewhere too. With this I'd still argue that there could be some value in just having it as part of base lib.

Let me know which way you'd like to go and I can either drop this down to just compose, or close this off without the merge.

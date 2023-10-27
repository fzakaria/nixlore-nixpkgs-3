From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: 3.0.0 -> 4.0.0
Date: Fri, 27 Oct 2023 20:20:24 +0000
Message-ID: <10672.c1783460626@nixpkgs.nixlore.dev>
In-Reply-To: <10672@nixpkgs.nixlore.dev>
References: <10672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10672#issuecomment-1783460626
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@charmoniumQ This PR was written precisely 8 years ago. Unsurprisingly, I don't remember the exact reason why they were disabled, but I can give you my best guess.

The `FIXME` comment indicates that the tests were no longer passing when `rr` was updated from `3.0.0` to `4.0.0`. Since I didn't file any issues in the upstream project, the test failures were likely to be due to Nix rather than being bugs in `rr`.

This usually happens for a few reasons, the most common ones being that Nix runs the tests in a sandbox (which can cause failures e.g. if a test tries to access the internet or tools that are not part of the inputs of the derivation) and that sometimes tests need fixes such as converting `/usr/bin/...` paths to `/nix/store/...`. But there can be many other reasons as well.

The added `preCheck = ...` line indicates that I did make an effort to fix the failures, but it probably required more effort than I could provide at the time, hence why I gave up and simply disabled them.

A good way to find out what the failures were is to re-enable the tests, run them and see why they are failing. If they are no longer failing in the current version of `rr`, then they can be re-enabled (a PR is always appreciated).

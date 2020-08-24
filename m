From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentoonz: Init at 1.4.0
Date: Mon, 24 Aug 2020 21:41:19 +0000
Message-ID: <88591.c679381179@nixpkgs.nixlore.dev>
In-Reply-To: <88591@nixpkgs.nixlore.dev>
References: <88591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88591#issuecomment-679381179
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be done without the `qtbase` `libtiff` override if `qtbase`'s `libdiff` dependency is removed.

`qtbase`'s `libdiff` dependency appears unnecessary.  I chased that dependency back through the commit history a ways.  It was added a long time ago & copy/pasted across many qt version bumps.  Today, `qtimageformats` ought to have the `libtiff` dependency instead of `qtbase`.

Concretely, attempting to build libtoonz against the normal `qtbase` that brings in the normal `libtiff` results in both the normal `libtiff` and opentoonz's custom `libtiff` appearing in `CMAKE_INCLUDE_PATH`.  The normal `libtiff` appears first, so opentoonz's `#include` finds the normal (wrong) `libtiff` headers and fails to build.  Mechanically hacking around this narrow issue by just removing the other `libtiff` from the include path or something is begging for [ODR troubles](https://en.wikipedia.org/wiki/One_Definition_Rule) which are notoriously difficult to diagnose from the effects they cause.

Fixing `qtbase`'s `libdiff` dependency is significant scope creep for adding this package.  `qtbase`'s `libdiff` dependency is in its `propagatedBuildInputs`, so removing it from `qtbase` will break any package that depends upon both `qtbase` and `libtiff` but failed to declare its dependency on `libtiff`.  `nixpkgs-review` wants to download 16G and store 60G to rebuild the 1406 packages that depend upon qtbase to check them all.  That's going to take a very long time on my hardware.  I started on this, but didn't get very far because qt is currently broken at head (#96159).

I created PR #96210 to get the ball rolling on fixing `qtbase`'s `libdiff` dependency.

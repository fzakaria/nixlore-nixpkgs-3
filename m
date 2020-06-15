From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiled Nix references build platform binaries
Date: Mon, 15 Jun 2020 05:56:16 +0000
Message-ID: <75324.c643919045@nixpkgs.nixlore.dev>
In-Reply-To: <75324@nixpkgs.nixlore.dev>
References: <75324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75324#issuecomment-643919045
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be fixed by @eamsden in #81317. It looks like #81153 was a duplicate of this issue. Unfortunately I can't confirm the issue is fixed because building `pkgsCross.armv7l-hf-multiplatform.nixUnstable` in master fails because of rustc.

If I cherry-pick the changes of #81317 into commit 131ff6dd9c8 (I used it when I originally reported the issue) and resolve the conflicts, `pkgsCross.armv7l-hf-multiplatform.nixUnstable` builds successfully but still contains a reference to x86_64 coreutils.

Although I think this issue should be fixed, it isn't important to me anymore. I already have a running armv7l machine with Nix, so now I build everything using it instead of cross-compiling.

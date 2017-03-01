From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qutebrowser: 0.9.1 -> 0.10.0 [WIP]
Date: Wed, 01 Mar 2017 00:47:24 +0000
Message-ID: <23244.c283209135@nixpkgs.nixlore.dev>
In-Reply-To: <23244@nixpkgs.nixlore.dev>
References: <23244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23244#issuecomment-283209135
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things:
 - do not update multiple things in the same commit and it would make sense to do the python modules in separate PRs so we can check if that breaks anything else.
 - qt57.callPackage has changed as of yesterday, which is why you have merge conflicts against master, but everything is OK against nixos-unstable. You can read more here: http://lists.science.uu.nl/pipermail/nix-dev/2017-February/022900.html

Just out of curiosity, with pyqt5 5.8, does qutebrowser still segfault on exit?

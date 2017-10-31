From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: Introduce stdenv.cc.bintools
Date: Tue, 31 Oct 2017 15:32:39 +0000
Message-ID: <30549.c340800726@nixpkgs.nixlore.dev>
In-Reply-To: <30549@nixpkgs.nixlore.dev>
References: <30549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30549#issuecomment-340800726
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answered in person, but I'll copy here for anyone else that's curious. `targetPackages` refers to the package set used for "emit time" dependencies, i.e. packages used by compilers  not for themselves, but for their standard libraries.

`targetPackages` formerly had the `__` prefix because its a somewhat unfortunate concept---compilers really ought not to build their own standard library, but I removed that, as I do intend this to be an official interface, albeit one to avoid if possible.

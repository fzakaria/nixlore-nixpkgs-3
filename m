From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove stdenv.isBSD
Date: Mon, 23 Feb 2015 15:38:28 +0000
Message-ID: <6528.c75566514@nixpkgs.nixlore.dev>
In-Reply-To: <6528@nixpkgs.nixlore.dev>
References: <6528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6528#issuecomment-75566514
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed and think this should go in, although it would be nice to have more direct "feature flags" in terms of things that builds actually care about, rather than these confusing categories.

For example, newcomers might still assume `isBSD` is true on Darwin, because a traditional Mac OS install has primarily BSD-based tooling. Using Nix on Mac OS then goes and fills it with GNU coreutils and friends, so the BSD-ness of Darwin decreases significantly.

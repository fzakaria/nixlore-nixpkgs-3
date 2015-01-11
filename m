From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv substitute: avoid using a temporary file
Date: Sun, 11 Jan 2015 19:25:43 +0000
Message-ID: <5714.c69507182@nixpkgs.nixlore.dev>
In-Reply-To: <5714@nixpkgs.nixlore.dev>
References: <5714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5714#issuecomment-69507182
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also be fine with a `mktemp`-based approach, but the simpler the better. In my case, my darwin sandbox knows about any outputs in the store and grants write access on them to the builder process. With the `/nix/store/foo.tmp` file, it dies because my sandbox specification has no way of knowing about that "output", and thus granting the builder access to it.

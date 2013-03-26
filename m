From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] Unify kernel builds
Date: Tue, 26 Mar 2013 17:06:52 +0000
Message-ID: <412.c15471661@nixpkgs.nixlore.dev>
In-Reply-To: <412@nixpkgs.nixlore.dev>
References: <412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412#issuecomment-15471661
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically I worry that this 2 GB "dev" closure will end up making NixOS deployment more heavy-weight rather than less (which would defeat the purpose of multiple outputs).
- After a build, the "linux-sources" derivation is still in the Nix store, so that's 500 MB of disk space that won't be reclaimed until you run the garbage collector. (In fact, depending on the Nix configuration, it may not be garbage collected at all.) While currently build trees are gone after the Nix build finishes.
- Unpacking the Linux kernel sources takes 5s on my machine, so it doesn't really seem worth it. But YMMV.
- Making "dev" a lot smaller sounds like a good idea. Whether some tools need *.o files is speculation. All *.c files can probably also go.

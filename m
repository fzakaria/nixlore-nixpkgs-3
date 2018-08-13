From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: allow patches to fix Cargo.lock
Date: Mon, 13 Aug 2018 13:15:23 +0000
Message-ID: <44967.c412513786@nixpkgs.nixlore.dev>
In-Reply-To: <44967@nixpkgs.nixlore.dev>
References: <44967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44967#issuecomment-412513786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuilds are zero, because the source packages are fixed input derivations (derivations with a checksum). To check if the checksum of a fixed input derivations stays the same one also has to change it to an invalid one, because nix will not rebuild it otherwise.

From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchtorrent: add flatten argument for rqbit
Date: Wed, 30 Dec 2026 18:28:15 +0000
Message-ID: <432330.c8230622094@nixpkgs.nixlore.dev>
In-Reply-To: <432330@nixpkgs.nixlore.dev>
References: <432330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432330#issuecomment-8230622094
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have a use case for this. I want to be able to fetch a torrent & then seed it from the readonly store as is, as the the torrent is expected to be. Other fetchers have toggles to say keep the VCS directory. Unflattened keeps all those piece hash are ready to be served. This makes it easy to use a torrent in one’s Nix configuration without having a duplicate of another very large file on the system. Instead a daemon should be able to just be pointed to a `/nix/store/$HASH-the-torrent`.

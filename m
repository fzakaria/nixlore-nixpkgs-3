From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/host-sink: init task module
Date: Thu, 12 Mar 2020 19:03:51 +0000
Message-ID: <47518.c598365268@nixpkgs.nixlore.dev>
In-Reply-To: <47518@nixpkgs.nixlore.dev>
References: <47518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47518#issuecomment-598365268
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is https://github.com/NixOS/nixpkgs/pull/80113 that adds StevenBlack-hosts, and I just introduced https://github.com/NixOS/nixpkgs/pull/81945 such that such modules wouldn't have to resort to importing from a derivation to add host files, which this PR can now use too (but not for unbound :/)

However this PR in its current state is a no-go, simply because it's not reproducible (in addition to the not-so-nice `builtins.readFile`). This seems like a good candidate for [NUR](https://github.com/nix-community/NUR) instead (or [Flakes](https://github.com/NixOS/rfcs/pull/49) in the future).

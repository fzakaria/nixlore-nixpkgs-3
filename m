From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add aggregate job for a forthcoming nixpkgs-darwin-unstable channel
Date: Tue, 11 Apr 2017 17:15:05 +0000
Message-ID: <24799.c293333413@nixpkgs.nixlore.dev>
In-Reply-To: <24799@nixpkgs.nixlore.dev>
References: <24799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24799#issuecomment-293333413
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should Nix default to the nixpkgs-darwin-unstable channel on OS X?

I think so, yeah.

> Should nixpkgs-unstable include Darwin builds?
> Should nixpkgs-darwin-unstable include Linux builds?

I can see these going either way. Probably a good start would be to say no to both (except the tarball in `nixpkgs-darwin-unstable` but if `nixpkgs-darwin-unstable` (which will almost certainly lag behind `nixpkgs-unstable`) turns out to regularly be super broken on linux we may want to change this (so e.g. groups can peg the same nixpkgs rev on darwin and linux based on the channel)

> If I have a Hydra jobset that I want to test on both Linux and OS X (like Nix or patchelf), should I now include both nixpkgs and nixpkgs-darwin as jobset inputs?

I think the answer to this is the same as whether you test against both unstable and 17.03. But I'm not completely sure.

@copumpkin thoughts?
